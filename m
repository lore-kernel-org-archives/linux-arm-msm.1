Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407328;
	b=FzajOKQ6jGXpyk5hhHRX6gurarZU7wVZSFJVVueL97DsJoSV972xhPeyPDna5kAUK2rc
	 Z+ARL6p8VaJVZNN31Z3hKGXk6TedYhoQLywcWCc9+zgjXG23ziiHfr/qunNpbNEO3FKaI
	 bVQBN6ZZFD5mcmF4Yzpl9lEvo9fWk46p2X3khELDL95KpRUhTqjUntTrlRiQdecuvQh0E
	 26qfkpR8hpjmbRLNXtO5y+k1CfaVTy3sgkU88t12qe0It/nM9tfFJF/4vqTk0v4mQbxAW
	 aN13xN0xNXbArFD3Ypa3Pzh7nqr+7LznoE0WDNXdsGzjxnPN91LLm6v4mePbd3tXDhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407328;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=sqd+QmCfH8IFb+EoV2n3EXNd+XYqjwKREsJXL8MFEsc=;
	b=Y08PmHSfn5YD6nfXDtxVXIa+uHjqcrCWy+tPHagzuHOPYftqXAOsfBpREvAJ+XLGpQbP
	 eb9PpMDYmyUBxvM3F5mkCcsiI0WvmR8i+ns++DkZfyWwLlJyy0M+MH/sgIdphOeRzp+Q+
	 kZPJBH3nSO0zT7QE5LqVW8EC2pHhYVN0wX8+fmqh+OTiUU+wFAzQaJslIJ7oRLKfjtS1D
	 fmDdWPfJUCm8yqGAz7FcN0wW52skL1WUGpxq4wchxalqQ327LwisM9HBhg62jiqk9ch4v
	 jJW4vamThQ4YmB7f88D63+bFR5lq0nD0UZW0Xf+QmFTnvAyQwQlzEBFl8+Ve0LtPOOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TW55Kpx3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TtXdyd6Q;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BF9E606A31F
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 07:48:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BF9E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TW55Kpx3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TtXdyd6Q
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7lQct1744309
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 07:48:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=sqd+QmCfH8IFb+EoV2n3EXNd+XYqjwKREsJ
	XL8MFEsc=; b=TW55Kpx37hEEMBz2M94FaU261AMXq7Tj5mMsCf6D4WqgAgkFkGs
	NyoK+AeHsHUZBglMrSgJah57e+ybgOOa2MQvzZhrj16gO0vqyFfUe3SfBSUZI6+7
	mbOeJ0fDZqx6bhwYa9SDyk7VP8sZMHai08tgYUnJ8XqqVxvaIQ1b/1mUIzXVG8Uz
	dlKkrRswf2XxW9ibChsM6jPAPjOy36nsxfhzad7jMKxr9th6ABvn4aYCf89r+c9s
	TJNYnPMzukqcPDdFkmAnbQJfFyBxQ2l8lMGhtp8gHzefAnTD0vywyUkU2zOeZBsS
	Ci5TTDv3n6uy6lQJfBElD8W3yJZs/0d6saQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbcftka5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 07:48:46 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f479e8ccd3so4164985ad.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 23:48:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797407325; x=1798012125; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sqd+QmCfH8IFb+EoV2n3EXNd+XYqjwKREsJXL8MFEsc=;
        b=TtXdyd6Qqj6dpoCIj9MLG58PIx45N9MpjDvi+Oi75EunUAfhZYUwIkrml0Q4LhzNy1
         xqWZpBhA6kfrvou/AZOiAxlCnw7ztI/DWlWL8ODzkslSEUvX7kdC2q8CLsOdaur17Hkw
         XGL6OWRK43YmN48tyShWRZa+fj9S69CKoiJD1UUOFqys6lusqJtsJlGXmxs+ZY3Y5DkR
         pMJMLLCE6QFUR3Np10soe81j5OKxOtsLdDSrm8lhh2T0+GphpT+AUaQ1JFc5C6J1BAAb
         pG17rmsRLl2fvoTLo9DI/R8X7/OSx76d5uZWj1fXW1FhxlR6lVSIW0UmZ+Nk+RhFqNw0
         0dKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407325; x=1798012125;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sqd+QmCfH8IFb+EoV2n3EXNd+XYqjwKREsJXL8MFEsc=;
        b=ywtGODXGdxafefSY5RnkzD0oYY4Dp/re5NE6cIrsGXlIhieVkrKTStEcW/HT138bgw
         RIWIPsAjS4P9uiXF78xG7JiWB6lcj6RLqGlkCVPjNWOpeCWIsAOC6m74miYuhcSuRJLa
         LVY1iwabGLaBl/aLbYufaxrlmTyHw9rvzxhDn9tgDcHK5zJeCQwrUMseEz5whdt/x2Co
         eQcTCq4lPHTD5vxJ9H1tz51tGqL3CSyf5ceEFtIwzX3xn/+pFd0YHzg18PdN6q0zdJfj
         l38JVQB7i5MGdGc4DFXgerETGZryulVuaG17voztXJWKp4PPbwlr/vsCPuzEBNOqpzE6
         BaEg==
X-Gm-Message-State: AB4q+uFlE0GAES4TQjxMZIMASVmr8MnScv6xlWny78LXsnqgXFWz8STI
	Vl8ik1NpgSEmdD1wxDjyreV67XD1iRh3zq00cdmg4Mby0Sxe39p0/8sMxZmhcTNSuDIxtRb8bE0
	ccCcpgYncpk24YGvs7iPf+t3uC/Av3bSjI75fdtsIbGn9gFYOhBf6fZ9EhMiFj/KI/oND
X-Gm-Gg: AZFdTZe7X77fLamek53Ps7SW1L9d5XBZzTSF8IBkqgkrDROPpLLrsTdaY+S46Cl8HBE
	dOtxjvEHiI0MogWbh6lwImYrQo0XErG+ov+42uT4wOUhhFOYwJjiDFZEy0tgvao7/8TpQWje1aB
	OqGUNHlp5R5w7s03EBEnAi34Ydlg6sWmGPncphTChkpe0IyHenAv3+lCz7wvq+RF6xeAyNlRd44
	S5Vyhhbce8yvwzuzGM4uRuS+HeQWwNOpM6T+9TyQegf1Bx8ylNK6Jhd3Z2WLJQDa2J5L2ujuv/P
	Y1DVu55eN6AI88xJn9XCMIjLSQm5QVjZl446hTk02Fcc1Ma1nbmZhTR/MJHLY1KyjEPujr+sfCI
	2obm7bX3ufJODMPApAD5f5LivhJuwxykh9+UPUE7258OJJfavBdhI1Il/I0i2JU2A8feNEWDkIj
	GKtAmrsJivgOYWfeQfPHc3nO+wWQb8Sfs6QHzN6Zf0xMvhOdrqDlHHm2TSM0LRQMkjg19Qx4DT7
	K/x
X-Received: by 2002:a17:902:cf04:b0:2e9:5714:607b with SMTP id d9443c01a7336-2f51f204a56mr30417205ad.0.1797407325487;
        Tue, 15 Dec 2026 23:48:45 -0800 (PST)
X-Received: by 2002:a17:902:cf04:b0:2e9:5714:607b with SMTP id d9443c01a7336-2f51f204a56mr30416945ad.0.1797407325012;
        Tue, 15 Dec 2026 23:48:45 -0800 (PST)
Received: from hu-ninanaik-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28b30sm39497245ad.13.2026.12.15.23.48.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:48:44 -0800 (PST)
From: Ninad Naik <ninad.naik@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-spi@vger.kernel.org,
        devicetree@vger.kernel.org, Yadu M G <yadu.mg@oss.qualcomm.com>
Subject: [PATCH] spi: dt-bindings: qcom,sa8255p-geni-spi: Add compatible for Monaco SA7255P
Date: Wed, 16 Dec 2026 13:18:37 +0530
Message-Id: <83c902b3b2d373f2f4a715bc2576cf030b4cf2da.1797397676.git.ninad.naik@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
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
X-Authority-Analysis: v=2.4 cv=C9Z8WgP+ c=1 sm=1 tr=0 ts=6b22425e cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=YvjAK0eWqcKgnAGB_1UA:9 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: hOO_p1_Mu3PcR5HGX711NtQQWKofFNeZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfX+2NlsI9d5Nvo
 5MEnyI0vUx7qqCymieDWwMObSJS9LHV+Fy36RG3uMF2hx+r5ydosVL18JzRcemtpT6ixkjmFenv
 C5j3nGbD1Egaf1mrGPlFKh+P1cHU4H9QJXn3gY62OKZsQkB1jfbcwkhFBtCPUtTCU6XHHDdxggN
 CQNRcWCeRMBAJKUS8SOk9Jxf3dH1FEkhdUaoMQlH6nCc3mO1kGi/YSSuU1UcSAfllezxGkqM4Ss
 Yx9pQMumaShpmlMYkKMiEBXCH32xvoSOiM47lXYUdP1JW2FACt1aGSL9KwHeYc2E4/o+uN2E74u
 U+ec4Wc5m7kr9TAVbPepg1vpVwxEJP4NU6l1mCvS6YLN/ecj6OU04SBD0jsqpBnaJd1+ihn3SHH
 WvjOIkvTvlSpu8HesJ6C+eHMhg1vY0X3WfTLu/Yl9Bk5dhy2kPz7MfXOtwYZARkiBnt6jhDEgNt
 8YWCxDfkuclkHUuF5iQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfX4N+PEmcIbvui
 STS0N4zLruccXB/UHNjcNqu3/OO9TrlQ+eQ8OnsznG5qbsIHTZZJCireXacUuH+Ob6WhIo0li8W
 Fo2UXMJnfRfTqEQ3ogLIq+NB0xS8ICY=
X-Proofpoint-ORIG-GUID: hOO_p1_Mu3PcR5HGX711NtQQWKofFNeZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160030

From: Yadu M G <yadu.mg@oss.qualcomm.com>

Document SA7255P QUP GENI SPI controller, which is compatible with
SA8255P controller.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
Signed-off-by: Ninad Naik <ninad.naik@oss.qualcomm.com>
---
SA7255P is the GearVM variant of the Qualcomm Monaco automotive SoC,
where firmware manages the platform resources over SCMI.

The SA7255P device tree using this compatible is posted separately:
https://lore.kernel.org/r/20261216-monaco-gearvm-dts-v1-0-39a5230075c0@oss.qualcomm.com
---
 Documentation/devicetree/bindings/spi/qcom,sa8255p-geni-spi.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/spi/qcom,sa8255p-geni-spi.yaml b/Documentation/devicetree/bindings/spi/qcom,sa8255p-geni-spi.yaml
index af9ac24debe4..9a5b95bd4ebc 100644
--- a/Documentation/devicetree/bindings/spi/qcom,sa8255p-geni-spi.yaml
+++ b/Documentation/devicetree/bindings/spi/qcom,sa8255p-geni-spi.yaml
@@ -15,6 +15,7 @@ properties:
       - const: qcom,sa8255p-geni-spi
       - items:
           - enum:
+              - qcom,sa7255p-geni-spi
               - qcom,sa8787p-geni-spi
               - qcom,sa8797p-geni-spi
           - const: qcom,sa8255p-geni-spi

base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
-- 
2.34.1

