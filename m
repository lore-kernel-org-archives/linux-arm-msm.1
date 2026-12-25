Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798164589;
	b=CudKAruhF8AON+RRSt6ox1Wt/+SOeIsTdo8jB9Ipn2YK0wsxQycJncpsfjgDem2WGPVs
	 zD1sqR1PL9/L53kZaTl6UxvWCfPank/HvtCQAAffnEa9GKTlPZ9gRjWg4fMBj+cR3Nk6l
	 hepcUcJpRt+bCmCNX1AgBIiEn2CGAn/EnJMjIDjsj33cW9Vq0FajExT0UtFIm//fWOPWI
	 q6OahDHUe+Z/KAWL+NRj/MKLsO/Ln0uj5Jf961f6csXmeM5EWh3TF0aOahGbLW4KHE4m/
	 Jppz1CuoQPI9MzXqD2+VWWRCi4kyGN/QYfS2vf5yn7GMn1TpLyvTagJgnzO0/RFw3Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798164589;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Zt2hWSSoj8aTbPKwBao9IcEzc0o6r/2RwALNUaQDSlg=;
	b=OpvTLmiisuXqrzpOitdzdOso0xjYpe32sZC3MxQFtra8oK1aICzlBpqizTwg4Oke6BAD
	 mF8OlWsEBjzt1ITHj6tktRqK+NHZlm1o4tuBMyGwdvoWwvfTKuMbEnNgXWn3lJjmoheXA
	 Zwimqcf/QGbw6xinMh7qKxOIFxg+U7Xm2maIXgajLNJtjGshfIWd2mxz49gXKIUSIzhd8
	 TA4+/j1Zcr59TXpWeXhto4ZL2b4Rdg4Q6IzMFf3lmqM4NRou7l7Q+6zIxIcNmcFeH47te
	 CrBz8++sYYoIbRdjnwEBVFbEzvS1/IgpBKax6Yhp/KmtqkOyEM6fTjNoV6X81T6nE0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nUUAX4rj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SPGuDB87;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA906606A323
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 02:09:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA906606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nUUAX4rj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SPGuDB87
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP0RDh03255013
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 02:09:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Zt2hWSSoj8aTbPKwBao9Ic
	Ezc0o6r/2RwALNUaQDSlg=; b=nUUAX4rjWcw5scqvhLQVY/oT5hQHuIZzDM0ZDy
	kmDV/4ljGnJ94mt3pdB7IfUIrMrFdbh7/cSFFQuGjXAbn4n8ry+vl+BQzgSUSxJH
	cIykOzsI1UJjZy1W725isAwuSOBohQn6Yh8X8vouY1z+qF7ZU6+q5gp+TQwMBWLt
	bll9nCQniANsItcLdGcztR6cYE3IJXACMWiyHXbYQrObf/kzjJC3QqbflFOAGazb
	xRvTINNb7L5ASayz9SHpXXMfIBNv2zcj5I/Hh2pxQ1lOh/ZU/ndpE5k8Wt7OoQXS
	L/9/rnoAygm3o4X09kErBvkfooCuY3yrwesM5k/+pABrknwQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js278a1us-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 02:09:47 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38ab6e9c69bso623455eec.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 18:09:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798164587; x=1798769387; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Zt2hWSSoj8aTbPKwBao9IcEzc0o6r/2RwALNUaQDSlg=;
        b=SPGuDB87ryAVt9OoHAZ3B0oQPAK0k2TF25wZ3SQIKqDvYRDuxcXOrK4F+gJLhilm5L
         DmQIrtBkTMR9UYopAQsQ3cskZeS1A8DyREO63AMZHqaw9HTXUBzAJPYidNaEQC11yTOD
         vNiKhFvO59ZhdNKp62qjQ78emFKxIw9LFf3vwQ4LpBHpNUNHs/kKkw2YGwaIK44V+iL7
         saNvAU5zpE00cNtVrtxi/nI9kKEhe0nos3yMnKwPqEFpfU211Rof0MaRFENinLh4BujU
         Io3uwe9pMvSXOAYju9wjr+J/U5iF/aSSsLqcP4sr6k2VymhOtRSlIb3M8FSOKOrY1Ydc
         OI0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798164587; x=1798769387;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Zt2hWSSoj8aTbPKwBao9IcEzc0o6r/2RwALNUaQDSlg=;
        b=B4NmzEXa+X1Y/6/cgjhRCvbuptwUkcxb/schJdU9ddCT7PcVkYKwt/LOOQyjlkDD5l
         YFjINq8PykU5k5KxEpG6LcQHl8evVd4d8fN5svHasn09Z9KdV+oBlVkYxa6UqsB8Y5ZH
         5iVcZFJJdUG2N8lq08taYNf5sFCvxl8f7G25d64OivnsdhjZ5sSZ85IIw/hUMWWZV421
         B4wygDQSM1SJtmZhcFBmMf/IF5z2f8wSqtIb3svRlZPfmmDsvm9vgBJpI2fqe1nM3EDZ
         dgNBEWonXG5NawYIndr/g2E9ThtXlE0bAs1U9ahqyJckO473nGGrF4PA2ftDc/RjWnOy
         bUGw==
X-Gm-Message-State: AB4q+uFMs08gwILu4hj8JvRVnjO4sJYgf+gP7aoeKM/bNICfXcW7Ussc
	C/2LnoZ+mvj40/Ej83/f8X1HXhlISelw0OtChBD/pMtNZbSf41msdNBsij2NYIDVjm5iSN4iqkr
	eLMozFKmMt1fLEu9h+3prLXtksS3G+Ym3I0+ocrmuPCq0/vBcchzxYRwrvL/7uWENV5no
X-Gm-Gg: AZFdTZfyv5Nr6DT+Zzxp15U8yC8oO9o3U0Viqd9Wmo2HFU85pYKDkSNs8EMEffuLrJc
	HInUbwLXptHQQKjcuTUfuMI1jLhaHSofyHK9KFxZ9+BSznNv59hrb6EswFEme83hZOgElDTvygG
	c4OiRmeUBIYHJ91ElE8TeKVU2mXXMka6EJn7UqGvG6OYHJDn0nfcdahoidqoLxvVnwBD9FTH5/A
	VrAQIzij8IXX/OK+iRXplQf2UPfc7TKUWgVwN8CoNIyt5dYfa+o5WKuD+RfP8oh0Qko/VdQsbHc
	QYcbmE1fCceykyGZIWVntZQjlDuL1NKjRis1HvzFsWFdWnpy/5YOn1HYJP2PK/ZqpRfc9BNQpG2
	DUNeLtI4NsJr2Chd867qvidVV/FwhfJPWApzSkXWjFBW7QxrnBiUC1WJ/kUj66eWVzXUJmX9W4W
	JmSdFdazPisPtuA3U=
X-Received: by 2002:a05:693c:8844:b0:38a:b414:e22c with SMTP id 5a478bee46e88-38b18357f2dmr10559606eec.14.1798164586602;
        Thu, 24 Dec 2026 18:09:46 -0800 (PST)
X-Received: by 2002:a05:693c:8844:b0:38a:b414:e22c with SMTP id 5a478bee46e88-38b18357f2dmr10559572eec.14.1798164586018;
        Thu, 24 Dec 2026 18:09:46 -0800 (PST)
Received: from hu-junlzhan-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm32218520eec.15.2026.12.24.18.09.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 18:09:45 -0800 (PST)
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Subject: [PATCH v5 0/2] Add QCA6595 Bluetooth support
Date: Fri, 25 Dec 2026 10:09:38 +0800
Message-Id: <20261225-qca6595-bt-support-v5-0-e46f548b0d61@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAGLQLWsC/4XPTW7CMBAF4Ksgr2vkGf8k6ar3qLpw7AkYFRzsJ
 GqFcnds2JZmM9KTZr6nubFMKVBm77sbS7SEHOKlBP22Y+5oLwfiwZfMUKABRMWvzhrdad5PPM/
 jGNPEEQbrAJT2wrJyOCYaws8D/fx65jz3J3JTlerGMeQppt9H6wJ179+CBbjgVkjyHQnhBvMRc
 95fZ/vt4vm8L4PVngW3JSxS4xCgcb01jX4hyW1JFkl1rVQ9gidyLyS1Lan6XSupNQaFbPwf0rq
 ud3HNLUarAQAA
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798164582; l=2680;
 i=junlin.zhang@oss.qualcomm.com; h=from:subject:message-id;
 bh=uzQrrxymc+pglktZ5jg2eDuj/vSg0W+k+qry/vaJCo8=;
 b=jZaSpJw0c3tVCOX1ysIbx4Po5rHfQz7B2XIOKX+BPHaTkRydsxapwEd35GIOMfIMyfXXupJbU
 4q0LYvX/B2BDHjSF8xSbUcTlrtG9w76MVBqOMGAu7ToxMt496KmBz2+
X-Developer-Key: i=junlin.zhang@oss.qualcomm.com; a=ed25519;
 pk=ZA4/lUSk8PQ4+0CiVBCGwtV36u4sz9Xbuz/4rpeoVw8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAwOCBTYWx0ZWRfXxClLCcU57BDX
 pMa4kSJYfIVFYhb1SNnBQKwM9ycNsXtJq/SET+RYaMr2apfIRSeQehushC/a2Qo5vyuiRdEsI7m
 JQOmI0vQUgHcGRNkxyl/rXtjoyC7jbTZxsh97lFiAjE55DhKTAT3E6KfuDKFoFlKme4UKfk65Fc
 qL830JW9fTrSXfY3lkF1cEAwYy2KF3n8LC6zxHhbZgdQwhS3iRCunmx+suM55oO+BSa982Y/FuN
 foFdZXGe8wEVx4Y/HZPTZqyIvkJWWqdXtHgGzEBEQZsgsY2X1lFCghvY0Fo5uE95pAZIPUAeAOW
 TfpjNNoYUlsLjKC9K0S1cCIa7jEj/gx6QMUQBRM63ogNZEj1LlhyWOG+k+5b2Sziqv5Tv0smLlZ
 DX0R4ZjmEJxjBIj8tfEFPzr4Kf+6pBQnIN4inpYXJjOWxdbEzDBtvabTbHrFZjZVu8RFIHAFioR
 4CTpsVK0Nv+eDRgsTfQ==
X-Authority-Analysis: v=2.4 cv=FP6OVOos c=1 sm=1 tr=0 ts=6b2dd06b cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=bC-a23v3AAAA:8 a=Dei6p5SHAAAA:8
 a=pGLkceISAAAA:8 a=COk6AnOGAAAA:8 a=epbeU1afslMC50563UwA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22 a=FO4_E8m0qiDe52t0p3_H:22 a=M-Yerj1wOn-OpK7r_3ei:22
 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAwOCBTYWx0ZWRfX2rLp2sKtR3td
 AtNH8TwU1Pg8Rkh9ohOvANIF3XmqNMCKN2XKiamQ+eh19432HFEoB28Rs4ch/XFJdixhTrR5xTV
 ZWibZ5BcATIeoanl55/HGf9fNnThObw=
X-Proofpoint-ORIG-GUID: 5xxyoJYlc4N4tNJiVqEv2ySXKZ5I_-TG
X-Proofpoint-GUID: 5xxyoJYlc4N4tNJiVqEv2ySXKZ5I_-TG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 bulkscore=0 adultscore=0
 suspectscore=0 impostorscore=0 phishscore=0 malwarescore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250008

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

