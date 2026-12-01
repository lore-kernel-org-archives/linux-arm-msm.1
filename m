Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796115756;
	b=0K/nWONdm+PZA3t6NyRwkisY2/acu15DDsnNsUMtpN0ykidxBnPnJrRv/R2ZziL4HOV6
	 cZXYtQ9NsINlhkF1OZGjrmbyFcIOLm2iuAI0ZUv7zAHXiARmmEM/Oi2vR+L9C5j3nv1nJ
	 5WhW9mJanO1LHGKGy1dxh+mCf8zgtxYJ3doGiDsQFLbACTJDiFipxLgV6m9mRIAclZdba
	 G+IYaeoKYNFeu6HYwkXMimEso4oTM7PkJ26eY7Tq0u9VxWAvDA2YigGTDS6d1PeuvSWHm
	 mNHsmjQbLySFCq+R5q8+bNXq6FHHoMktHZbEHWl1tY2ffVy9Kd56XGhQvJDWkGbMYJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115756;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=C2GAv9FNjBLEtbkIDO8V9G6TAoDzDbGGodWNY6ihkbs=;
	b=EqKYp2DoY584qvVkdQrNU9VyjQSFGMndRoiWf4f0kw8zR1cQs5SniF6qYGEPVikEjBHV
	 CzyIRgR2Iy2ZbgJvyX1/iXHXb3cEBDd0YlLqaPQxgjCgDg4P4aZvZyhgXbN9ausqC7Y9W
	 1nQSTGACft3vsYqndHHJzXVkoEAMO3WwqT1AkxHGpaBCKn0jkJi0v5c5csqyXM7z2i4Z1
	 CM2ArhFQcR2qEysFTUyTkLLlIptMjQrZN10JzAUIz9qn8qITgYHG9O+2G3ngKoRthy0uU
	 +G721xAZRNkN/mZTD2w8w5BiFoIQYxld1l9U+LBFDL0aGjOch6mt87yuUXQmD/dtc8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MfasrCm4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NIy7G+XS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7230606A31A
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 09:02:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7230606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MfasrCm4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NIy7G+XS
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B13xYEO4156642
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 09:02:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=C2GAv9FNjBLEtbkIDO8V9G6TAoDzDbGGodW
	NY6ihkbs=; b=MfasrCm4CPkLMGdHcyEUrVsocECkKGEV9cGL3lptfPt5FKnnGEf
	aYof7McbNuHcQsyGRDCwCqy397jGgJx5cfsvUEiSvnvUoA0Rc/U452eQBH1WnCP6
	QZlJLXbkCJaUFOTNlMDRfjpbk+x97RF2ZD6ilomLtFALt3voy416sS/ebNUgeCxw
	2m4vD2r7xbSDGiT7Ik2XydjB+9980XXXsc70m1Y5YwRf7CX2Amhs0sJQYZ55OF+y
	/mGNmC3J5WPNzBTEFU1R6O409uuyzYuM43DGkmOWmE/KJsfyIy67gEjivrh19SOA
	X/Ks35A6upiWlKedyEiL2TawHe7Vo4rSFSQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9pts14ww-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 09:02:33 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4232374d6so15575759a91.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 01:02:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796115753; x=1796720553; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=C2GAv9FNjBLEtbkIDO8V9G6TAoDzDbGGodWNY6ihkbs=;
        b=NIy7G+XSKqvK95uZhEGbS4Ay/fAMvJJgvQUvHMnWgftbgoGC9+JW75pWOY3+/vwcp+
         UZfLMN4KhCQG728RUHfbYCtOQiYdiWVLQNkSP0qJ6xLWTD0C7kYUEu6m/KfO5BAsO8T9
         xJNrYkUaKcwln1dxTc9o/sPg7aSgpWfafy2KJE8+e9LbXaOIji57JwCl2QVcA0pQB4Pm
         m5zIKGB9n0CVbzCbnkmtN7+B3GkJEeuk4Kp5gYOTBbKaFGeLC1q3gCoPQWBmlbGVct+c
         uGqOvo/4sMK3uW0AMawmQuH7x/zQW1KwPhPwdLnFfvRXmtJ65rMUwZMBCmO+Utgrr9Fo
         Xamg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796115753; x=1796720553;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C2GAv9FNjBLEtbkIDO8V9G6TAoDzDbGGodWNY6ihkbs=;
        b=wzCLXp3dziOi2AWSznKFCp3xAM2cBh/sc+tPcULQm3KjXqaeCU62ikqg8x6AriVoOb
         CbnAji9jvrNM1emFD2bY6QBUhprBo4DYVgbxU+vIVTKFaYHS9NxAktxs+zCW7UNY4wIf
         ULDxD4DRyIEmPj7IZbCwzt+LuVjfOK5k51AP5YWHZz7LVZfihJ2rq6floRAxz5FFvRoT
         QUimy4vbOI4q+o6x5IXQedRMcIUDNYY3YSSTI/vqgLTb3fRSHDTNNxHdD9TAN0cr0w39
         vUx6rBTSvDulrAerDc7btVpFUyAsggBHOUP8rhaGvm+GWZirbvSaaPSu5Cid9yb1l9dM
         8BVg==
X-Forwarded-Encrypted: i=1; AL+hErH6v2UDn1s2akSMyKz2Vjx21gp19gecp9gJKQoUnUyaDBctzzceqE2zHiQ6nRBI+CXsKiJA+C0Q6+GyNFY8@vger.kernel.org
X-Gm-Message-State: APuU4Z9X55OXpYc9/UMPdk0XbIWCYZxrMMHnePoTVy5KQ6imW/m6YPNx
	NWZZuV/o88jGBfFCVd7UQYbsaaii/7ej8EMbenTDhbCFpA8Hd9cj9dQEne0hX3kVqMRnNnu0Fe2
	gSGj4Qd6uVPiKtZaN2Xpo60ikfulKZNydZcku12yw0/mDMarQEXtGqu0mv3hiNcBEk4Mm
X-Gm-Gg: AZFdTZdmu7bdaoBgFBqDvgIawEs82JUrR02PkkFV59UsXUTBUvQ6EnVAjPhPbkyirci
	JrT1XlPWQpi4shCzjwLHdFf90nhL5ppavJfvnuDyNzgIxUNlnKUBKeoE3wEJjhQ3s9ZZ/28IF/Z
	vFi/uO5y+v9UosUK9lPv/WFiLjmIZGzBUTBBXDQZtrM24o8DS6syEhyNIqMZGSdl1lwx026wRyF
	XcC2QAYghEvQts37fnorMQmlyIAftrnewLDGGNsZP/pYss4B83YIoNnA06KY8N0nhkaF3uy8HHB
	GzwN3lbd/HSVgr4CmomRUzRZ2axUJRTXSx2QvyKkqhHZTFBopHgtkBAPkJwcCDXWo8iZjXO1BeD
	CSvm80cDKQn3rnpesInN8r4g0BZldIkFbbCQ3gBnX/nYpwt4iuXD7pJfauz0xwnwveSs2tSMQM3
	aMrRIux4POI49cLRl91ToxKgNVHP/v1yw4
X-Received: by 2002:a17:90b:2701:b0:3b0:ab34:afc8 with SMTP id 98e67ed59e1d1-3b41c8d9280mr32688547a91.20.1796115753302;
        Tue, 01 Dec 2026 01:02:33 -0800 (PST)
X-Received: by 2002:a17:90b:2701:b0:3b0:ab34:afc8 with SMTP id 98e67ed59e1d1-3b41c8d9280mr32688523a91.20.1796115752825;
        Tue, 01 Dec 2026 01:02:32 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d002a77sm19099763a12.16.2026.12.01.01.02.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:02:32 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH] dt-bindings: misc: qcom,fastrpc: Add adsp1 and adsp2 labels
Date: Tue,  1 Dec 2026 17:02:19 +0800
Message-ID: <20261201090219.414376-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzNSBTYWx0ZWRfX9bERWi82vTlW
 XydMs8T8bXMbQVB3AV+XgL1aZAUDqDvDtZP4vId0YTYZV4E0VJnZoi3uU73C0iYZzaXUXovwaqG
 geSN8Sva2+cvQgQpwafYq53UJTy8BxG1nvm1+SR02smgAg5nByKGO0k+xj5/sNAOVftctZs43D0
 9tUgH59vaWf3NpDq4IcrX6WR2a8kfmgoXju2Ddq/ELJMkfrz5b7Cu/Vpbks6Xbi8HFiMaO9D6hI
 EGp/3a6ulOLkzHK6MRONfNsPDOI4H0bLF4h6nu+H7T8zG2WB9S7B/iA20dVa4XNz1X7ecbX+Ohz
 3jOBytCZv9Do/FsZGROmxBVN9KmaBWzkfFTzqFEKAd5BNnMvIuRiZXNs7M0QXStu7Dpqmp/WdIH
 cmi3lEfxrPebC9fz/2mJNq4XUBY3XcREU/miMhRB4g/AppZHqF8TR8Gq0OSLz1BGyZjmAMxzXrH
 zFMJU7dvKCVeD97J0eA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzNSBTYWx0ZWRfXzLMp13pfyr8H
 kc67eZYhY5MlrTYOfWrPuUaQV6yaZMlfbDSPVg5ClCYlXjuzm4rKSyWUlCiSDC8ad7BPOwe4YeC
 7J7Sv7tc67tBgoo1rF/jW1PHp0vRIWU=
X-Authority-Analysis: v=2.4 cv=Cqoq4X4D c=1 sm=1 tr=0 ts=6b0e8d29 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=vKo5XRuFOrhUANs-OLgA:9 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: dh1t_BPZjs-8i2cwFAHS1YwLonA4oKNn
X-Proofpoint-GUID: dh1t_BPZjs-8i2cwFAHS1YwLonA4oKNn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010035

Nord has three ADSP instances. Add labels for adsp1 and adsp2.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml b/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
index 6b6ad95d5cf4..6db0e95475db 100644
--- a/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
+++ b/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
@@ -33,6 +33,8 @@ properties:
   label:
     enum:
       - adsp
+      - adsp1
+      - adsp2
       - mdsp
       - sdsp
       - cdsp
-- 
2.43.0

