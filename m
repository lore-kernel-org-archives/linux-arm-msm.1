Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798211789;
	b=lXJMhsSjfMylzobzqNIhFLLEUHBNwQ1M6TpuALsaZLXoiRyjeaEy3t7al9g84ldDh/Fd
	 ei7bedWUuPwiWTCaHNm9aj6CPYb0zNTBG9JOCfCJaRgAvHmoYI8FGnSFE0qM7oaFxRhIx
	 ei0f0SO5UeOAwyRFF8M6AXPwc8nXUoItssq1Bmxp2TIAYyFECG8dg5Bi1NxwL6tbrtnhc
	 zbdnxXN2UZvzi1Z+7nLrUifPtUPB01Nvrjq6n1NgVAA2hHaQWiuz5tQl23cnE6Z/DRztb
	 7vfQ61cqJWk+HrVneWLzTbXGuMnAolflxfnT6thplTGrxEnilwydzxHqWY5NgxP7elQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798211789;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=CG488t+JTkYB3bdlPLWTBT8MeXuS1EKXATZ5K1RIJLE=;
	b=FPn2qs5sTTSCvEtfJwGhun0ZfLZggYrj1eQEkoCbZHVFWwRm9TP3iIgKLdK3h2N3wUMr
	 yXfmsYvtLpNSlJbDV2bLOw+SSX/DBTe/Fs5NamKcSToGXcf95Vh6Gzv+Zlhvy0dRgz3Q5
	 1q7pH8QPKI4E9qtENJ+EpmwUpyq/hloCCUQKSCVPo5zR3DwYgABgbIbPHXgUd+qBBalXO
	 sXm+27xET+9o5OYAzavIenxMDgDVc/ZhVhWc/flu+4Ch9KS2OieWx1g0NPhMYaJtStKQ1
	 Eq+3FH3b70RRi6lgH5A2mvLeFged6RWEyFPWOBHlxMM7WXUF3KNBbH+dTJ2Oix60QzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UlvbWBkt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kiQ4kbmo;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1438B606A31F
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 15:16:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1438B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UlvbWBkt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kiQ4kbmo
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPCAn7j3138497
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 15:16:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=CG488t+JTkYB3bdlPLWTBT
	8MeXuS1EKXATZ5K1RIJLE=; b=UlvbWBktDespyqBbtOuFjz85GKi8odH8zZaCV0
	cjRD5ZVPQ0oChC7mVosAddKk6Oox4231qvrnftQcRC3oygeUPfL+TAKHGGdK7mwT
	D6hPZ/2VraQGiqt7FXU+2tJJ64q7l0GE+59MO3epURF/aniSrCkVSXm1iNmmoTYe
	5UUmJdekol5mC+xMUari/7b3Yhm6mNRHK/1yV2kLMr9FntHQ/h9v9AfEy6WFd8Ik
	Iv4Fnv+DAqwa3Jsx/aqd8s+wPndyRZWhdTqbcvlhNuFwrHayWKtj08dxozZkvSDV
	9zt3ZTKqypIaxhQtz/pyNBZ7uQ//vIhVPlJC3XTMcGLQ27mg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js8hfjb6m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 15:16:28 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38acecf9349so4083587eec.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 07:16:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798211788; x=1798816588; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CG488t+JTkYB3bdlPLWTBT8MeXuS1EKXATZ5K1RIJLE=;
        b=kiQ4kbmoz95/GfL+lpHThrfEWWWZ+k63s/qa+qlMeVvi6qSF7aIQFAERZtXpaoV8X9
         z3+5Gyn4zL/AbATZ0YP48NyJipju00y2dwynSGBkD2Kc2hOSMvBWYcYIQX3XsSl41z3O
         IEsrfkwuvOhk6iF6VqG8/izz0GinK61FI92C8xQROVb7om3OUqL8chOxuR+w3auHdsWG
         dzFX5q4CR/Z/mfrt9CWBfcZaqgSxbRFH4Wr5SfRJYkEY67dyEx/ZVC9h6INWL7Z9SMBb
         /hsyC3TDkWiFx9vZrAs2qCYhZdbZAoblTNzk3AbralhfukpIXPBiozV1BhEwE2pA7wCP
         NPzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798211788; x=1798816588;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CG488t+JTkYB3bdlPLWTBT8MeXuS1EKXATZ5K1RIJLE=;
        b=15qXwsIZGV7XjT6rDaZafaFJYkOWbLTweE0spcWe8IRbj/H5TN37iV6MbHhLFbRXUV
         y28vVSarwGlXUQJ6SSBP7V4XF2w6IllS/KjUu1Ed+sZvsuBlVayI/fSrOdPI61vaTlxy
         qF1yT/ToI84L+i2VzzZIQ/lHKYdcYa2DfXWY+hFWaNGjJJmmsZxyIT+lVGah7jT6ChxX
         APEXDsmgSG9AIzePGwU69smISWITPL1LN05wfVBpza4GMW+4yUnDUl78zZDkkwfUfeBO
         jewdWmSFJNli76kDbbjegPyx6omIg8CJt2Slk09Ew1G0Zg0MyujP8IxTfIdghJF4lEwj
         I8RQ==
X-Gm-Message-State: AB4q+uG3CCtkjRTdftesfJuNkk5NKwY3mT6ZSaHZ7zgoNgXaxniHcO6f
	VZTRe5DuVRNZaVq3DCabfADN1aFT9gBXknq0T3EPa4nVPgsLyJgrVJTNrVYUObsKuM5OtbCUgYL
	4y8JLTqsd4f6C0MPTJdyrrgbIAMsiEyByQ6Pvy3hZBukijjpRyFGSCheShncPtHf/2tgG
X-Gm-Gg: AZFdTZfEI67rq1boWq4FinYftZPQkAOIeYkCroESa1d3zfzPsk7CcagENfqnCVKZRDZ
	m9usBt/ZRquuC63hV/e6VQdKsd87MwLzWh8MDI8oLcvidjbnrMudGEk4y9USBjC3w+z0gfwVwlA
	lvCML3bomq1hAIsGvb8/w99xs7J8B+T9AATw5iBngufHyhP2KkIl7fITKKNXSQQ2NusxFE5HH52
	3ksT7lcaYKjgj2k155XlS32Xm4/0Q0zdINa0xzbN9IlTdwv7dAVHCmSbOiVLOomj4Y/JPASHgr6
	f3p6DTb93OE+tdXt3gtvJeXevRa4jjqLY7tOfnq9/xIaiGeJTKtUC07WNSAYGbDG6JJFZdD84Gb
	VGIt2CA7/067MIVoONcmkQlK69fwwb6YusesVJGGlxInPDN+a+owXNjHZdUbQnCoEKtOI4OM3V3
	0IS9oJyOB+sJSZjY4=
X-Received: by 2002:a05:7301:1484:b0:389:e910:b742 with SMTP id 5a478bee46e88-38b27960634mr18304703eec.32.1798211787590;
        Fri, 25 Dec 2026 07:16:27 -0800 (PST)
X-Received: by 2002:a05:7301:1484:b0:389:e910:b742 with SMTP id 5a478bee46e88-38b27960634mr18304684eec.32.1798211787116;
        Fri, 25 Dec 2026 07:16:27 -0800 (PST)
Received: from hu-junlzhan-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm28674378eec.29.2026.12.25.07.16.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 07:16:26 -0800 (PST)
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Subject: [PATCH v6 0/2] Add QCA6595 Bluetooth support
Date: Fri, 25 Dec 2026 23:16:19 +0800
Message-Id: <20261225-qca6595-bt-support-v6-0-873611105267@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAMOILmsC/4XPy07DMBAF0F+pvMaVZ/xIwor/QCz8mFAjWqd2E
 oGq/DtO2bBoyGakK82cq7mxQjlSYc+HG8s0xxLTpQbzdGD+ZC/vxGOomaFAA4iKX701utPcjbx
 Mw5DyyBF66wGUDsKyejhk6uPXHX19+81lch/kx1VaN06xjCl/31tnWPf+LZiBC26FpNCREL43L
 6mU43Wynz6dz8c62Noz476EVWo8AjTeWdPoDUnuS7JKqmulcgiByG9Ial9S63etpNYYFLIJG5L
 +K+mHkq4SKdNr1ToRDDyQlmX5AaOZmM71AQAA
To: Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Balakrishna Godavarthi <quic_bgodavar@quicinc.com>,
        Rocky Liao <quic_rjliao@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, linux-bluetooth@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Junlin Zhang <junlin.zhang@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798211783; l=2958;
 i=junlin.zhang@oss.qualcomm.com; h=from:subject:message-id;
 bh=FxXA28/zDiP8fXXvluPjA0lhbSqdHvh5I+IEDuYkOgA=;
 b=QU+KbqIRufDQmNeY4DEgfPeghJamK4WqEeY+mcVFyzgv9621TghKOH9cn9Hd2h+TKknvaaZWU
 NBU0tzBlTe9D4a+04Jx6qCeALwx5b/AHISYURNFE2fs6CHRCfZfZB/u
X-Developer-Key: i=junlin.zhang@oss.qualcomm.com; a=ed25519;
 pk=ZA4/lUSk8PQ4+0CiVBCGwtV36u4sz9Xbuz/4rpeoVw8=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA2MCBTYWx0ZWRfX6vewnVTpdl9k
 g+uWpzNV2BoXJM3eEAdt6V8kzz9HcPigZ6Uvw+IKCpR+QWvXerbBVeEP34QL0Un5aDlq5FGzLtM
 3TNtkXNTH3jwbbzZAJNFreqK1dYs7yY=
X-Authority-Analysis: v=2.4 cv=OI+yTiaB c=1 sm=1 tr=0 ts=6b2e88cc cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=bC-a23v3AAAA:8 a=Dei6p5SHAAAA:8
 a=pGLkceISAAAA:8 a=COk6AnOGAAAA:8 a=epbeU1afslMC50563UwA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22 a=FO4_E8m0qiDe52t0p3_H:22 a=M-Yerj1wOn-OpK7r_3ei:22
 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-GUID: ZonUrjzaCQGxDdDxnkR4Hvrrw5JzkMyw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA2MCBTYWx0ZWRfXw7/eE8dvPiBQ
 1XlnSQdMLl2EECjnR3KqRYyfm0NyxsApcCDyI0/ZQA1+O1gowRevCJhok/WMcPi42J+zQ7Y7EOE
 /1AfDRbGspIQBCU2YTvq6UCUlDicKIDudkYYzdCozMLilpTF1kwoTQxysAblX6NuHr5ibto6JgS
 UEfU0ddmzpQvGMwQTB/GoNPCpVxsXRf+UoQ5/xEGEQ+Vb8UXhMi1+Iq6V+Urqz6fG8U54nfG4/m
 +bWlYF6JWO8r5kcpODWWzFv+NnGo6+xZkBDQ8/8Kdz9IJGw1N5I72V0u82tHuf1eIXdRUpoxhUa
 mOCLhxkw0IpGz1qk9abf40IowbeAUdaJqkAtfmZJnjtkXNp9CaFwJXKVJedUiB18mlQy5rCsWrN
 scyaEzEO30GwsQ6kUjeFBX9zN9VNywLoZ+suz2lPcn89LjvWovq6FeZShputkXwHg6jr3HNAod8
 CvpZyttN7NgZqZ7hnHA==
X-Proofpoint-ORIG-GUID: ZonUrjzaCQGxDdDxnkR4Hvrrw5JzkMyw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 priorityscore=1501 suspectscore=0
 phishscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250060

Add support for the Qualcomm QCA6595 (Genoa) Bluetooth controller,
a UART-based Bluetooth controller in M.2 Key-E form factor. When
the PCIe device (0x17CB:0x1102) is enumerated, the pwrseq-pcie-m2
driver automatically creates a serdev child node; no manual Device
Tree configuration is required.

Patch 1 adds the DT binding schema for the auto-generated serdev node.
Patch 2 adds driver support in hci_qca and btqca, including firmware
loading with the "gn" prefix and wideband speech / valid LE states
capabilities.

Signed-off-by: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
---
Changes in v6:
- dt-binding: add description clarifying no regulator or GPIO properties are needed
- btqca: add explicit QCA6595 no-op case in qca_disable_soc_logging()
- Link to v5: https://lore.kernel.org/r/20261225-qca6595-bt-support-v5-0-e46f548b0d61@oss.qualcomm.com

Changes in v5:
- dt-binding: fix subject prefix to include "Bluetooth:"
- Link to v4: https://lore.kernel.org/r/20261224-qca6595-bt-support-v4-0-a83e8662037d@oss.qualcomm.com

Changes in v4:
- dt-binding: remove firmware-name from example (driver auto-selects NVM by board ID)
- btqca: read board ID for QCA6595 only when needed for NVM name selection
- Link to v3: https://lore.kernel.org/r/20261224-qca6595-bt-support-v3-0-49834b21deec@oss.qualcomm.com

Changes in v3:
- Fix hci_qca: add QCA_QCA6595 to baudrate change event drop/wait switches in qca_set_speed()
- Link to v2: https://patch.msgid.link/20261224-qca6595-bt-support-v2-0-7c2117cba675@oss.qualcomm.com

Changes in v2:
- Fix dt-binding: remove Linux driver references from description
- Fix dt-binding: correct firmware-name (NVM only, no qca/ prefix, max-speed 3000000)
- Link to v1: https://patch.msgid.link/20261224-qca6595-bt-support-v1-0-a03ed9e00cf6@oss.qualcomm.com

To: Bartosz Golaszewski <brgl@kernel.org>
To: Marcel Holtmann <marcel@holtmann.org>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Balakrishna Godavarthi <quic_bgodavar@quicinc.com>
To: Rocky Liao <quic_rjliao@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-bluetooth@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org

---
Junlin Zhang (2):
      Bluetooth: dt-bindings: add qcom,qca6595-bt
      Bluetooth: qca: add QCA6595 support

 .../bindings/net/bluetooth/qcom,qca6595-bt.yaml    | 41 ++++++++++++++++++++++
 drivers/bluetooth/btqca.c                          | 15 ++++++++
 drivers/bluetooth/btqca.h                          |  1 +
 drivers/bluetooth/hci_qca.c                        | 23 +++++++++++-
 4 files changed, 79 insertions(+), 1 deletion(-)
---
base-commit: 0c7c851510a20a7151e0df64861ed380f17e07dc
change-id: 20261224-qca6595-bt-support-21fac1145d0a

Best regards,
-- 
Junlin Zhang <junlin.zhang@oss.qualcomm.com>

