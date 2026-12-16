Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407316;
	b=FN3f5r4kCQRlp4rHs/Be9UQvNet6Mw76XPv3y94NqdFrFrubI22T7/KjXpO+2Vqu40iB
	 ww/7DN47Sssewh1MHIzqCxQKuZoYJxF+9jSy0M6Jkt+8y4leVoMwDFGVSAzMEqUKJO2Jj
	 sueL2l7sfJ64BIWTKvQX3TYFEuaqvL4um0RK1fgLDcI7Rfqi3/crVT9fn+2Q/RTXomnpM
	 yv+CpN8I2Qf+N9mi1P6JCDWB057PXkRVajXorh66N2FayBxpegDgFNJldaGqrjFiyS0Mj
	 E0hxdFKs2+t/0/mVGfb6z7J2rsJhwUn5J1AdGQKfeJ4ulwS3/sCatMiOb24QfQ+amtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407316;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=A0T1viJeatUWMyd1XXlw71Sk3Sc1nib9InZRjjIfMDE=;
	b=D8C7nOTbgT0abFBwifLroe2ujIPSI72ys1gzbakfkXHGsknStPDEC+ndo9SYyU2tQUB/
	 aBXUqObckSyDHt6/sByWL+NRWVU5s0hYdetLSj4FWL2aXsd14KxoMy/YxFpN89DNa96+V
	 EeBCIFcqh8VhKs4sNC1IMwtEOeDc0i4VS8vhQJgWH8UdEdolgd0/inUNwfV6bsZSc76xh
	 X9WcNI5K2L+9vmOgKxBnJsWdsRw9q3z1F1G5CyLeYKYDPK9d83MZvl4lCwlcR2forZ74q
	 TMSyw5PQ8TaooaeSdUemGpWYRQXh8LaYl/HVgnlXuyWZHddwHvE3WjA+4ZB/skNkGJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SDqzN0M6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZKdeI048;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D2B7606A320
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 07:48:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D2B7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SDqzN0M6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZKdeI048
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG23wM2732580
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 07:48:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=A0T1viJeatUWMyd1XXlw71Sk3Sc1nib9InZ
	RjjIfMDE=; b=SDqzN0M6C59hwEXlo53ORzj37bf8y3XM9OhhbGzMsjrryRyAEE1
	od+9SaDed/7YkaNHsT4IdRJ50zdLIQKaN1DR+7UX5BAwyNPQM++Guztywf2D0QOG
	DPGE/Q/YWt9nq/5Do7Au7mYt7GdHfrTiT5en8fpI9qgulecchKNtlf/sIqj8rSZv
	zw4gdkvUN1f9d+pyc5sLO5lpQvPGlGTxwQAlXg/MRA4SPimdPM4dpWJwzrSE6OgF
	/VHg+ipgQ7EhABGslDGgx+OzMluOSEoJ4lubjaLiH5BpdkXa7iwhzHm4IqbkD3+b
	GzyCl2rHGTrPJvvGMWuefwjYWzaG93OlGzA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhhjh79d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 07:48:35 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4be864bd5so313334a91.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 23:48:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797407315; x=1798012115; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=A0T1viJeatUWMyd1XXlw71Sk3Sc1nib9InZRjjIfMDE=;
        b=ZKdeI048n9HG9jNNlrDH0uK31C4wTki5DVom0sOhnueRwI7gYCv0tGWtaO0EiyZxAd
         /+zBcmUmOwnOVEnvRcQai5FfC67ADsJFP68pjJqaMWpbxp/Yctkn1IgCo/Qvkv6a/TIx
         xo7R8aekax1OL4PYGOk/XUFUOg9pCkQlcdOioyfjpRlkgsEEnkbFA59HIhcfl2kJDAiF
         0vkYbT/xPaWhzHlEyMGuhb0c+jFzBh6jxupiBe+4QD839L1sSZ/O3hNrKZBZOV+v1gzD
         QJFuWPTk+8ZKconvM6AF40g5U/NFovFxAjr41WAvkL+szt4SdfOc1t80wVNKuX1hJXlL
         Woog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407315; x=1798012115;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A0T1viJeatUWMyd1XXlw71Sk3Sc1nib9InZRjjIfMDE=;
        b=izW3+c6YBANnK+WCYrcQLpS7K59A/Efe3xL05CiXUXXR+URAWX3snLLCLVcEw1s0Wo
         huG1jTk85w0tQrpgHzpNTMfuUGJv63Qlm+zfUi/VpXtJlhxPndIkNBPhb15XxkMu7m93
         ZHcAU4D4XWeufGWY6jBMmqD7hJHz52ifgOY5b8dgyRup5rlBM+cyJ8RdO86DhgeblHL1
         uRuYj7nxSenWbKQ7eK5NHGT3BeOgHxzLmJMuyvQ6AFcWTVizajYfXrvm0lfIhVNc3h5s
         AQ7JMFjo8TU81GXze6udVKLuHKB4pnzSJZ7kpc/w3+fTJ5dMdaFujGUk+es6M8KsPPqX
         /5lg==
X-Gm-Message-State: AB4q+uF1tLgpOjTTfGI2qB4kUqEGGmukLQL8hsDTyVPhCMcM2dFWXMKB
	eAm/4MSIlvkaPg9bmsdLroFui2L0OMwehFjeRnScp/ffVmIm3f3UtRmtQFZeQAg9b+cKCfr2qjJ
	eGSXkoMwnFmIe94UJNjNiRZOBKbaW3y7Bj9rVOSMg+fBRGuPOQIVdyc5nDdoh18zfGkaY
X-Gm-Gg: AZFdTZfUjRaou+D6ytMz3JxdNd1cpDBoEfMaD7uu0x4qS/1gTsaVs6X8mJl/SD6H+Xe
	8n3PZ6GkS2gd4yEcmUo3S2pgs0BD9JOyuJ0OzVCLxz8scGpOc0+D51I5w+rVqJ6IvHHY7sWgAUn
	pyI6f1A1KRyxA5xWihDp1VDMuv87Vhz7HEViZERoM1SqtEhZ/PzjSBFL0oQqvAWTTPERpilNOcN
	aOJK6cciOdFm2C9kwXRs+CliHR616QScL3N0BcbeHhqmgoR0LShoNWohbG10BOms96hu3u+r0WU
	fTQcfp/BcDBO0LuCnUg+qOJo1R9Ren3CtQ40xa8KzyPOWQz6mIrfQNVewjaL34Zk2dSh3Zvc4mC
	iBQOyDVY30GHWX4cYImi+1pDAiL7OSq+A1slqE1bcjP/LB23tzFARRYQ8GTBxDGkahSkNlASGm/
	g7UraQ4B5lzSPPrQanjh+R01RXbcKWK2MzD3up6MqycfGlDLnhJg6rIVynKUWrgEPjIxva+u033
	pwFUw==
X-Received: by 2002:a17:90b:3b4e:b0:3ac:9c37:9422 with SMTP id 98e67ed59e1d1-3b945eba278mr2750834a91.2.1797407314750;
        Tue, 15 Dec 2026 23:48:34 -0800 (PST)
X-Received: by 2002:a17:90b:3b4e:b0:3ac:9c37:9422 with SMTP id 98e67ed59e1d1-3b945eba278mr2750809a91.2.1797407314186;
        Tue, 15 Dec 2026 23:48:34 -0800 (PST)
Received: from hu-ninanaik-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b950d5bc7csm1905314a91.10.2026.12.15.23.48.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:48:33 -0800 (PST)
From: Ninad Naik <ninad.naik@oss.qualcomm.com>
To: Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-i2c@vger.kernel.org,
        devicetree@vger.kernel.org, Yadu M G <yadu.mg@oss.qualcomm.com>
Subject: [PATCH] dt-bindings: i2c: qcom,sa8255p-geni-i2c: Add compatible for Monaco SA7255P
Date: Wed, 16 Dec 2026 13:18:24 +0530
Message-Id: <3f3ac7b7b5fc2c1b096ef5670e7d2f61eabd6d82.1797397676.git.ninad.naik@oss.qualcomm.com>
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
X-Proofpoint-GUID: iEYP2SmyEtwjTeyWH_tY_wcenI-5F5eF
X-Proofpoint-ORIG-GUID: iEYP2SmyEtwjTeyWH_tY_wcenI-5F5eF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfXzaxshqc6ftST
 GiB5SDk65pj5xgBaK8D+HsKKYXXhr/6onacixLjc35+hO0ZYCSKjlL/f4VtO1HWH+roxja+QwLe
 AiJW0RRtcsSUo62j35VPzUZ0elrFxzI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfX6HJdqMjFRP3G
 GC5Ihu3dXAj6RSUPKCdIF3iHHwt62Z7LP0fhMfXpffVPqCh8WVF4HmCr7tuTmlUMQkb5Y9VRyQB
 C3s2WCx34dlChrubTcoQhnxdQM2GqiJLHDFZasn3jI8qYBG3joGwwCIpwL1yYnrP7++oUQmULOQ
 tsIg6thxeOfaGPuVZ92gUmj1+6IsATRZo7JXKmJZykV4q6GXjUX6eSvZEelp/SjjcSafsX2++pk
 XWjgrOVey1dzgls2VsI2DpxNP9TGVBUqcUj3qx/YPegd6b6blobFVJJlcHhZb2dETSRtgaqJ+z2
 MrprfNJe6eQWbvE6uk6AeWoPaDK7CVP50+fUiiKeFLp4vLB/z3EaoBTJ1cEZEOd4T34a3jm4fPo
 h0GSvbMVdvI6r677yxPz5zxFZnxLEXUQF1MhjcPcja8IoZxmm7fUTErSWNmbyeHBgjkuZbkFGPC
 edJbdK8G9+iQQWAJt0w==
X-Authority-Analysis: v=2.4 cv=M/bYuCws c=1 sm=1 tr=0 ts=6b224253 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=YvjAK0eWqcKgnAGB_1UA:9 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160030

From: Yadu M G <yadu.mg@oss.qualcomm.com>

Add compatible for SA7255P QUP GENI I2C controller, which is
compatible with SA8255P controller.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
Signed-off-by: Ninad Naik <ninad.naik@oss.qualcomm.com>
---
SA7255P is the GearVM variant of the Qualcomm Monaco automotive SoC,
where firmware manages the platform resources over SCMI.

The SA7255P device tree using this compatible is posted separately:
https://lore.kernel.org/r/20261216-monaco-gearvm-dts-v1-0-39a5230075c0@oss.qualcomm.com
---
 Documentation/devicetree/bindings/i2c/qcom,sa8255p-geni-i2c.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/i2c/qcom,sa8255p-geni-i2c.yaml b/Documentation/devicetree/bindings/i2c/qcom,sa8255p-geni-i2c.yaml
index 4b2acddc23b1..b0ddbc2b2ac4 100644
--- a/Documentation/devicetree/bindings/i2c/qcom,sa8255p-geni-i2c.yaml
+++ b/Documentation/devicetree/bindings/i2c/qcom,sa8255p-geni-i2c.yaml
@@ -15,6 +15,7 @@ properties:
       - const: qcom,sa8255p-geni-i2c
       - items:
           - enum:
+              - qcom,sa7255p-geni-i2c
               - qcom,sa8787p-geni-i2c
               - qcom,sa8797p-geni-i2c
           - const: qcom,sa8255p-geni-i2c

base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
-- 
2.34.1

