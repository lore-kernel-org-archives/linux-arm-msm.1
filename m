Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844758;
	b=WDqFizFmQ00NAUZ0jj0cj+1HARyo8jjxK73M1MngNvfrCNbt65LAW5+6acWucvXEllpG
	 GCtKFWVedgn9TTS+KLeCfR9cXSdmJnGZrefKP/YpqXR/hSFl72opMVJVn27xNq3ynqNtX
	 qfCnxk5IC7gF7dE2Lgrl6aGKRYbPCnLHDc4cgxdLX5ls+HxsRRldBHplaXBDVF2B/WHjM
	 3AZD+a0STMMRQxRjKDPjrgfcJg9PwNlSCytuzMUSAynh9yUaxgkZlWe1x/6tGI2V79vHC
	 og0qQyF8/pBn8MOIjuWJm7830dBnpvJwRpZmG2NN8KY8hlB/pMwu/YS0xmXmJ/lAKtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844758;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bRGeB8RttodrmpY7WcRIRir7R+x7L4FC4HgyInHjjvY=;
	b=VDJDDMPRaLbyi2xXBSx8QhYuiox76YiXoUpfd8GbX/c+MvUfnleCQ/SYmsZx7GCewiv5
	 Rvkhcrzx5IkulV5PvbYhQLAzfUNOWVV1upjyqXNuzGChzZ39e8Yi3CWg1op61FogSvHaT
	 AbY+sRU86PN1NspEBUr/Bu68vf/FFLovPp2wzcIrpXzxuQRI5Seqjm3cpGg/Yt2dza2Fc
	 wM7lqT4tJzb2JcYxWOoqz8NuAmZ8y3VaX4ptIQL33YWOHRsN9f3k8LZBtdoqs87PNUn5+
	 2lZTrePmQ2AdnFdfG7L0x11wsTjrZWrkNf3eLFjkZMlE1TkeEFGorRsIE/ExTTZ5UFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T7atUdkg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IETquMCD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 783F1606A323
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 19:32:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 783F1606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T7atUdkg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IETquMCD
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9FnQGd715000
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 19:32:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=bRGeB8RttodrmpY7WcRIRir7R+x7L4FC4Hg
	yInHjjvY=; b=T7atUdkgMfdUKxpS/q0+n274kMP6BmrFb5hMe9MoVKImlwRNgGU
	Xv9ZERaUfnwNY6voHC/qLrs7R1pO53CEYAe1eUGFGE/vKVyx9zfFBTQBuHUNpnlM
	Cfn1QgkHmbTA7U9DLrfXq9BCz2yfZPG0jYGgkM58nFCmW0yu0k+7Cvi48VCemVHa
	FGdZpGxe5R5QeNF1OCUUd+S+j0Kz0l2HSwNei+f+vJKmC3CqLYAD7By28aJmZ46U
	5pBwzPiI4nQkeScGLEUH5jRiOhhYeAwHxrdLxZ4O6sKZsE56pgf0D2pyvMzO/1ms
	rSQV/u0uCX53itynDlAp/VqxBAmwDeqeqDA==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf591a9s3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 19:32:36 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e3b16ae735so903048b3a.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 11:32:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796844756; x=1797449556; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bRGeB8RttodrmpY7WcRIRir7R+x7L4FC4HgyInHjjvY=;
        b=IETquMCDE4GfAEeo/fFfnsZL6aYuqMxx65YScr4zhdf8CDgl5N3P9J/g04gRb1yIXQ
         Dzyexv7PWfXnAZRHl7CMVediS3rb9HtMVzZxgCQhxGUSe8+GTt+jrSTNRwX96125cXCU
         pvNI937rx1melJUdBpbBWNwFkcW7VnWTqGnt6VvLODHtuqh7Zsjk74i4eTdXpFzRNuml
         1ZMteD4J1hf3vOdET2DtXyKZ1tDxaGYgeyXFrebZww3g69bct7crNURsadrMaKg9Ubya
         XzR7gI4KjlUQSMHbb60ZpL9PW7/DN4BHBqn8Ra9Ll3jmu8rse3aZ+ZlG1p6YqZ6tR+RW
         rvlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844756; x=1797449556;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bRGeB8RttodrmpY7WcRIRir7R+x7L4FC4HgyInHjjvY=;
        b=cInoYpgkWnwH1EJT3BRH+zDCuiGqD4su1bpaLrFlA1dGtPJNURFKiydZcZsxxfjNoy
         pnU/z2XwuqoeI1/xphrycrGrIQVvgx+7Y68C1TaD7Aq3Jwh4vRBOPPcbz5uIHM0ApFgS
         pJn8pr4FjNSzXfJEFYuTUW4QBcNxtiRWqWeuWtMBZVa511OmJaV6R3H58CCdh1xo/cMy
         OCGjrh76ZAFEjngLqEMo3dpHR5mjEyQzVHP3GdOcTuQkJNiWA6dozRu1Wl7QZ87Pr5TJ
         eqNTDp7bWGtkbITXnkACWsNe8lsOeL/3ruym7A/9au2JsaSDf7UOr4EBbiiBWdlI5Rhb
         scpQ==
X-Gm-Message-State: AB4q+uGasyL5lhcHEu1hnqV9LqeCfDgWN6ysFvoTu8uWikSCl3j6F2WE
	QDFffYl3UUDuXU03qo5cT7iRAFf3KLKBMrtChjPdeIVLVxLUR7sg63p0wpYPyxG6sQHfYHimq3m
	KwDTk+QZuilyjsL78rSfMMVgAgjqbivznqFXzsTO8aPPf6BMKgcqZVe6pBCot8+D5m+Sn
X-Gm-Gg: AZFdTZfg++QRwATOrdqXsvZx0nTgkYvO6OMUxLclz4E4WvOfIo7FL8Yixu3esLknL3V
	oE0o9dLQ6M1IB5BJ4/Rj661Ec5HWUZsOXEt3+mbRgwOFhbXp1YsK8JiRSfPFmpx1Lrh5bhdq5wF
	OLdYP9A14SYIrMU96TBr2QzK64w9G42QYX4Zktbw2hgfMI/mp7fNQPwktZkcYAUFOOVbH2Iooj3
	gF9zoAsJIWTsb51DNqa73Tq+6REXyGDuG+owfkwSKbhpE8E7SNAnPVt8z673zJk9vz0Fyz7Nm9h
	MrFUNnLkXQVDJLrvONwQlBZjhYAuBWzA11OgbjmILuF4ve4/f0qCZwcjIqWtM+hcsgBfdrYnRCg
	3skFfRS0nKQxT5Uer5e+gsnQpUEomx/iw8QUajyGdxg3m7FPmPDjNmZti68B5gZ79ATJeEunIHT
	jk0FtZZkwOpm5ZhDYwdhZbSaIKzO++f7oGbf4ZqiWV71liLAQasBNYC/Q=
X-Received: by 2002:a05:6a00:179f:b0:873:e3b4:5d4 with SMTP id d2e1a72fcca58-8e4f88fe73amr3946811b3a.2.1796844755940;
        Wed, 09 Dec 2026 11:32:35 -0800 (PST)
X-Received: by 2002:a05:6a00:179f:b0:873:e3b4:5d4 with SMTP id d2e1a72fcca58-8e4f88fe73amr3946781b3a.2.1796844755422;
        Wed, 09 Dec 2026 11:32:35 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fb1d50d8sm2365059b3a.9.2026.12.09.11.32.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:32:35 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, devicetree@vger.kernel.org,
        Bartosz Golaszewski <brgl@kernel.org>
Subject: [PATCH v3] dt-bindings: serial: Add compatible for Qualcomm Seca SA8787P SoC
Date: Thu, 10 Dec 2026 01:02:30 +0530
Message-ID: <0ad61e54ae14ecf042b85bf073f28f22dc9730ce.1796844750.git.yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: K0LioEI_B_RS84yvOcaSYqx3z7WXTbx7
X-Proofpoint-ORIG-GUID: K0LioEI_B_RS84yvOcaSYqx3z7WXTbx7
X-Authority-Analysis: v=2.4 cv=B4MsQ+tM c=1 sm=1 tr=0 ts=6b19acd4 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=KiTKUbYwaCXuUAD60eIA:9 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX2+0ZLmqsUd2r
 2EVfauN6iPRG1IxW1m4mqdXkQsDB1V0wvtFZDxhyOnotGKBrNaSrrONjqUoWKVLzJknFV7u1jE7
 InR6A0hXb5VZNrwwuuQQm6L3XWmPX3U=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX7NGlRI/a7Yha
 uwiyyH1Tj5QEVdWDQOALGHXF90Ee+TCkgSyanV91zlofyp97MzJB73errooWacxlYuR3yTPOj1B
 esK2xesjRT1gPQnBbqyrJci8THpqjjYMuEVijjol6Eus/21g6FHDzt5kNzDHQXaX/ZmIZSTmXqD
 aaRR0kd4v/AN4ElVpxmZTkHrgOjAya8FYzpmqa67D/Q9DGeNN88Iy8FW4D8qD017Z6oFANhvYWa
 dW8t3F+ywGWDMKhLdQje8zoEdkfaFOBoZ3CTnQkdhyL9XJuvP4M5lbzoJ8pjiQQek3LBbNJ447V
 YgIbnT5nff4WxguO2/YK3F+1vbfpCylOm9UKDLG5EeIe4DyKk1qRZk0eju6b4JtGa+Vs3J3BzcG
 zDIHIukV6ikVrCJ2fe/TL1tNtp3ZhHRRY7cZnWK90QMVb0ORXd90G6rOc8kwiMjEvGIC5t0VrNM
 HMJbvMAmM9zMgeQSO7Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 phishscore=0 adultscore=0 impostorscore=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090073

Document the QUP GENI UART and debug UART controllers on the Qualcomm
Seca SA8787P SoC, where they are managed by firmware over SCMI and are
compatible with the SA8255P controllers.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
---
Seca is a Qualcomm automotive SoC. The Seca SoC and board device
trees using these compatibles are posted at:
https://lore.kernel.org/r/20261202-seca-base-dts-v2-0-43d1951f68e7@oss.qualcomm.com

That series still uses the old qcom,secaau-* names; its v3,
which uses these compatibles as documented here, follows from Bartosz.

Changes in v3:
- Use qcom,sa8787p-* instead of qcom,secaau-*: firmware-managed
  controllers use the SA8787P part number, as Nord does with SA8797P,
  and drop the secaau paragraph from the commit message (Krzysztof,
  Bartosz)

Changes in v2:
- Fold the new compatibles into enums with the SA8797P entries
  (Krzysztof, Sashiko)
- Explain the qcom,secaau- prefix in the commit message (Sashiko)

v2: https://lore.kernel.org/r/d41a6a0104cc10d450c23ab5790c009b940044fb.1796218513.git.yadu.mg@oss.qualcomm.com
v1: https://lore.kernel.org/r/9ec98ffd6cec85ad77738128329ec77777a1f69d.1795517676.git.yadu.mg@oss.qualcomm.com

This series was prepared with help from an AI coding assistant
(Claude). It assisted with review on the device tree, bindings and
driver (formatting and alignment fixes), rewording commit messages,
and running the validation steps (checkpatch, dt_binding_check,
dtbs_check and W=1 builds). All changes were reviewed and tested on the
Seca Ride board.
---
 .../bindings/serial/qcom,sa8255p-geni-uart.yaml           | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/serial/qcom,sa8255p-geni-uart.yaml b/Documentation/devicetree/bindings/serial/qcom,sa8255p-geni-uart.yaml
index 8496f822dfa5..cbad726163e3 100644
--- a/Documentation/devicetree/bindings/serial/qcom,sa8255p-geni-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/qcom,sa8255p-geni-uart.yaml
@@ -19,10 +19,14 @@ properties:
           - qcom,sa8255p-geni-uart
           - qcom,sa8255p-geni-debug-uart
       - items:
-          - const: qcom,sa8797p-geni-uart
+          - enum:
+              - qcom,sa8787p-geni-uart
+              - qcom,sa8797p-geni-uart
           - const: qcom,sa8255p-geni-uart
       - items:
-          - const: qcom,sa8797p-geni-debug-uart
+          - enum:
+              - qcom,sa8787p-geni-debug-uart
+              - qcom,sa8797p-geni-debug-uart
           - const: qcom,sa8255p-geni-debug-uart
 
   reg:

base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
-- 
2.43.0

