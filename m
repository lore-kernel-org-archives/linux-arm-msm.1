Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798104482;
	b=NFgv9HGWP1aV5Hxh8z8SMZPMnBnPfGVGuTNFX3UBSLGFvxVdQNVYpMu0WAuLP7uu+sCh
	 VgzBJ51b/ywXKaeF076YuRRH54zDDBuyzH/F0H0Jdu7xVQa3sOYIyze1e/qATnv7rEWyP
	 fcSOTHip5dLznAiHR0K3imcuNZe60D3jDYs7jR5lEC9Bl7ts5M0C9lXRg/x5NUz4ByUfJ
	 pZRa3GbJ0QXs6p+NJ0SXTwiwLDw/6YsFulI7pjDdM21DkysWLuImqvTW9Ka9zaBfJpjHG
	 l674FNyHS9OyX2XJOcLR6YeNueAYL7AeGWUDkRAJV1l7PJOyDkuDPh2QMc3NRLZrFsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798104482;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=QZVLb/NO0JzLT6wza8ZOKNmtCUMK6qXIgM6ELP556gY=;
	b=x6T62vge52yO3HoQVFcwqyZFOTmMqe2dO9pRoHtNJJOINLU9RW1W1/SYCGqKdln2BHSy
	 pLp6gxPhxGTp44JLUwK9DqcadsqtGKPj0wBXBLZup4/2C/7m8CHneTp6wXzsTSVR7ikK6
	 Raitj5RImiJ7EHNQ/CUhZjR+C7kcEivJdL9Oq/pn+I86Uk3uxi0jRN9QSlNEAFlZvkzQI
	 ZPv+7SnhcayIuEFCsPGWEUnP/u5VeDYQO0Y/ttTREoOKcYDIKG8j/3aLNxGdLHjh9kEsf
	 WqCJdvACGTRCiXgysKsFjYomQypMmIiYlVYLcza0w6QqRrnwW1dpvGu17ySFBnZYL/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rel8bY62;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ImKLiGc6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BB40606A31A
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 09:28:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BB40606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rel8bY62;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ImKLiGc6
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93Q2K1222291
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 09:28:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=QZVLb/NO0JzLT6wza8ZOKN
	mtCUMK6qXIgM6ELP556gY=; b=Rel8bY6264w4XtzwcIInLOCKni8OYd6ToYseNN
	PrZglct5M5+fJqgb4c/MKkOkz5eIr0H0ryGdKIHY5mtW+Zcv74Dm57FInYmYS49/
	d3qIFxeJuZzWua66Aq1Ncq7gC34rMQ6mPh28YovUothYns9HeH9hEFa2NxigNxyB
	S8Zb6Kdl2Q5AJb72WS0OeCotIbH5dgKurKXXfa5Qzkw1SScL1yQEYtxiM+I2KHy9
	35ZIAv8Z5g3Q2a0+pf1hkDHPp5t0FCXR1uj6abQh69W2ze2UzxB5oMQE9Ld0tWaH
	305n7o809de4fKJ1l6u/2TMtPMu898EOpcOew1zmoCVeMpZw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrfxnk2wx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 09:28:01 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-30bcb065bfdso3660365eec.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 01:28:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798104481; x=1798709281; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QZVLb/NO0JzLT6wza8ZOKNmtCUMK6qXIgM6ELP556gY=;
        b=ImKLiGc6P7A5hiZ2tOYV/Uka6hwr6YEYMaOEDZ1KHs12cM1uET7G2HjJcH0hVymrzr
         Z1nvLcMybOzvyD8Fo4hZXZRh95bB3jbnjcPhjlRBXHNVk7/IEtKRHv+r6tDyACvbYF2p
         juvu+owt/OnzIGCQZIGRZ3raHf1Wf6S2sti+7NvmRvv8yxc74Hctp9iBRn/pT3/BNptl
         CrwsUFdTCoIkNsdD9QZOPjbxVO1ujnJyzbUzpo1QO6gOxmKJQCQ4kb5IQQqwPuSATnmT
         ekPTwele6HZyXlBFJlcsbMGi064RZToNLPBcT0xxFElFCJdX/ilIn1ySjxUP6xmiR+A+
         tEog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798104481; x=1798709281;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QZVLb/NO0JzLT6wza8ZOKNmtCUMK6qXIgM6ELP556gY=;
        b=Ztm70odAzkm3r9THUQOlPW3lVnWm5k3byZaMffMa9Z91uBQRgcJpMW4hifTAmvxAiK
         ARkIUAdpZLshhqVWHtES9LXhF8qdTcyVtlnKo0CJ/LoPDGxQgrbrVahHMxI2jkMrHQ9/
         O2HCLPpQ1y7rGhEj8WjJqdzuyT72PiMNdJiE7inoW6jPOpqK5ii6CLMMW7GCr3JLAG6A
         C6dCIOyB0INhlHroabhb5y8d9/ZlTj+2EdZE7GFDMavB9uBOv1Lid5rO8CePIlMvHhEn
         xoEd01C9gQTVF73h4u12L6/CJNoLQGlxjCCXZeTNH3bNniejF4nfagWfPClR04VH4QcQ
         HfZw==
X-Gm-Message-State: AB4q+uGvf7MOVcgUSQdXJlPn6E1ga1Q0w4cgG72aNZ6GbHeGiZZkR3Hw
	Vv5X1XWp44WTnZVudsy7wAlA/1IOPvcRludcUVTeIHqPUcClVKm26vsiNJLM60ocNn00ulHPIh1
	YYihMwdI3wEDk+DQA4r/QykuOqHhk8PxlbpvhT+qbRTfjjYYzSB36FAJJJI5kaeyhxBTh
X-Gm-Gg: AZFdTZdOPo3+OqRx7Oh+z/fjTfVix4oS10U7v830A68Mko/r1Oy7LU/tGu5R2OC7E7x
	P3QS2vG5t7U3Pe+od4hw8ANf052weeGC74qfdNXLi31Eeup5+bhdweHckMDL76z9zAdZpBNTd0i
	ZQZND7iP54qmweqDGCPz945D6Q9CBDXwHRIySJ1UNV/E/4A5s5hq0FqtOpjlGT7uCGIGcSynGZa
	vC2ZcRQlFQgcAQXsnyIEs8dr00X8nl5ilFfF6gkFQsLhKWt5yX0V7OxuxXlMQ8GHSFU5JT1jAvx
	JR2NEebfrrl4nR+BgNK0YjaT4vTm8CVhvf8C/PubvIhmzidzYdSUCymlzzT+5/8qc2x1fH3x7Xs
	WcR89p5uJLf5cpDv44/aoVr101MmwLOubddeLNU58YOHlG8zfa3ogwU0+RR82Q60CpXPQKhK4YM
	6zK087tP7gobwVjYI=
X-Received: by 2002:a05:7300:8c2c:b0:38a:c617:8fdc with SMTP id 5a478bee46e88-38b142f9cd2mr11264924eec.0.1798104480772;
        Thu, 24 Dec 2026 01:28:00 -0800 (PST)
X-Received: by 2002:a05:7300:8c2c:b0:38a:c617:8fdc with SMTP id 5a478bee46e88-38b142f9cd2mr11264894eec.0.1798104480175;
        Thu, 24 Dec 2026 01:28:00 -0800 (PST)
Received: from hu-junlzhan-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366864sm48560109eec.21.2026.12.24.01.27.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:27:59 -0800 (PST)
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Subject: [PATCH v4 0/2] Add QCA6595 Bluetooth support
Date: Thu, 24 Dec 2026 17:27:53 +0800
Message-Id: <20261224-qca6595-bt-support-v4-0-a83e8662037d@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAJnlLGsC/4XNTQ6CMBAF4KuYri3pDAXElfcwLsowaI1SbIFoD
 He34NafzSQvefO9pwjsLQexXT2F59EG69oY9Hol6GTaI0tbxyxQYQ6IWt7I5FmZyaqXYeg653u
 J0BgC0FmtjIiPnefG3hd0f3jnMFRnpn6W5sbJht75x7I6wtz7OTCCVNKolOuSlaIm37kQkttgL
 uSu1yQeMe+M+F/CKBWEAAVVJi+yL1L6X0qjpMtNqiuEmpk+SNM0vQDtjqdbYQEAAA==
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798104476; l=2500;
 i=junlin.zhang@oss.qualcomm.com; h=from:subject:message-id;
 bh=NXSM9bF48BA91wAB7Vf0gfbwURX6XIiYKVlS5Lcbc2w=;
 b=PNan2Pa1GknRsZs0djqVWTJMtffkCaDu0Y6By02mpqiBBKaOH/umxZgs3NIs0GAQcvqvYwxIE
 Lx2N8EdMoX9CfjcsfyO42sSgLpamtNvgFZd9X52RW5esfyBMbZu1IK/
X-Developer-Key: i=junlin.zhang@oss.qualcomm.com; a=ed25519;
 pk=ZA4/lUSk8PQ4+0CiVBCGwtV36u4sz9Xbuz/4rpeoVw8=
X-Proofpoint-GUID: 78QCpS54XEyYNHEZCefLLkIRI2LZ-XFH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAzNyBTYWx0ZWRfXwQHGbuzdPEI+
 Rz2Mld5pH0/EBd7Z5z5pWmHW0q9Njuslm4NJOUomLCWRS8/KEzwsKBXXFUTCPHwD+hd3dEPOdzB
 EZLECV8GMEQIIcfbJXw0Tj8y2mjSbB2CSNrB8U6n6yDWsMunfhtEzih1aBl9XXqiafZfKl+Tw/a
 Q9721Zn1B8OjXFh/Jwj7YISUfkXudmv+C5ZztMwGdgK0zULQfuh8FHIazB4GDlQkjzEwkN1X/kX
 AY2VcTYJvSepnUL8f9R8TATtxd0ozJCyEDW7QIVxkYjEBWW/vf6Ozv3outGRGe599EvvEDr/N4A
 qpnFKwkQye7PMAcZnaxMooXL16Vq0UT0ZhsPRXJjM8/NYjnx3m0u/Np9ipGfLrVmZl/UUOxLHtM
 WzGGa/FHarchUZxr8+eSJyt7zKbOlaoHbRBCBQ1u1eOLKDw4YCq8ZShnws/HiDKYhNxJcfMMfU6
 1LnfoODAEKPW3h4/qgQ==
X-Proofpoint-ORIG-GUID: 78QCpS54XEyYNHEZCefLLkIRI2LZ-XFH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAzNyBTYWx0ZWRfX1J4qPEJEAblw
 PquHRM9Ot0rZ5MtV9A8vcLJTVagKugpVdRQSWpLJL+10/2riK3JfQlEv/sSofy8YeuyO3u5Xudn
 tA73NrDM3EP6EE6rmI/EDuhHyQnSi+s=
X-Authority-Analysis: v=2.4 cv=J4U/fwnS c=1 sm=1 tr=0 ts=6b2ce5a1 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=bC-a23v3AAAA:8 a=Dei6p5SHAAAA:8
 a=pGLkceISAAAA:8 a=COk6AnOGAAAA:8 a=epbeU1afslMC50563UwA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22 a=FO4_E8m0qiDe52t0p3_H:22 a=M-Yerj1wOn-OpK7r_3ei:22
 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240037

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
      dt-bindings: bluetooth: add qcom,qca6595-bt
      Bluetooth: qca: add QCA6595 support

 .../bindings/net/bluetooth/qcom,qca6595-bt.yaml    | 40 ++++++++++++++++++++++
 drivers/bluetooth/btqca.c                          | 12 +++++++
 drivers/bluetooth/btqca.h                          |  1 +
 drivers/bluetooth/hci_qca.c                        | 23 ++++++++++++-
 4 files changed, 75 insertions(+), 1 deletion(-)
---
base-commit: 0c7c851510a20a7151e0df64861ed380f17e07dc
change-id: 20261224-qca6595-bt-support-21fac1145d0a

Best regards,
-- 
Junlin Zhang <junlin.zhang@oss.qualcomm.com>

