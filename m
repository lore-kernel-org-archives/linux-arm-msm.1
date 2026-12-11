Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796993534;
	b=HPWu3jyJnzBOL3IrzXogD/3ekiylWb4uYoRBW3/9ZQB5tJ2wtElMW99mn6nMLcVmt532
	 8YyKdrVVedI0HJshphIBMAHn5PvXR2TsuPgJZdx5ZvWvDeCtJ5myDrNK4D9Jn0QCFcd30
	 XS7LZ1A47l2luA3HfrfAA/XqdWaUmsqIMtF6uBPj3xzvR+G4Zngvkgf6zB/ZTdLfZ8peJ
	 LFxvy47hpQ5nmXhx8DIJcSLS05O/+FI/8roJPZ7c6G71QpKRykZUdP14x/kQVpefavT7C
	 3C7hmg6AtakzRDWtczwg/7XC+XsXRWTKpaURqByc+HMPnja8imZ+h4N+or37ji1p+zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993534;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=oafN/LoNDiyBjdyIWZbkdxxZZ0CRHps4n0QdiWUFOHw=;
	b=0CaEt6DF0Lqa2sbLGsZRBgbYj9u1M+/IGWfEBA1Cc6q6JEtvybx7nY9b88Q4MqD8cNeE
	 uI9u9uPKE6Z/dX0yuS4Q9dvIZQX5wXlsbIrqVs95f3MSlT1C+Ax+flhzi19dkRjaUEo7l
	 /78PwLpm6C0J0ZrVyN9K6S0mRBhxZ0o3mbm68fEg27jUP71Yzj7ASnX1N7OWH/0mndISl
	 4JVPqBJxhVoy373zJOiAcQwllq3Rgid2NnVbTrO7wPMnH/NXbT2gNZziirlLQY2IN9e2m
	 sRBS+DMjsaEsjhfj9mjpoaclj1RKs//hmhlyzfAvAvJ/L5e6L+7XBpmg5ZC7HBjay1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CaRO0M8S;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UrWd4MVK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80509606A31A
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 12:52:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80509606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CaRO0M8S;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UrWd4MVK
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p5Dh1473675
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 12:52:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=oafN/LoNDiyBjdyIWZbkdxxZZ0CRHps4n0Q
	diWUFOHw=; b=CaRO0M8Scenoe8c+aB7kMH02im/FTXtDythdtfNItirGrj1rNhj
	8pBn03W1m2VhzQueiQHggNfTGTBq+O3Y2FnHgKQTZJ3NxiWswuzXJMmaiuQ371U0
	6Bh0pqtqVelNw+BVdyPISO9ZIzDqWCjn+Xo5ihUW103iQoIHEcEv1iPPyPxwpx9f
	ON9pOZUQJgxPywALk67kpxCsdY6If/+ZgLtJRtrYVKJ08UhlO/X8EQfa84oxI+tj
	LjFFZgYt3Bm2ohXoM8EflG/M3Pl0AhHGKbDucFEts6Fycg0vT2kGAsrwq7Lks+xz
	nPdT/iBlEWNmAFTVnmQIVY7jbujnHI4QQhQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbtf1a51-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 12:52:06 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b890462b83so967976a91.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 04:52:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796993526; x=1797598326; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oafN/LoNDiyBjdyIWZbkdxxZZ0CRHps4n0QdiWUFOHw=;
        b=UrWd4MVK9WR3zMP7x5l6Z6SFi0EjSHtcJja0duCqIrumcGbfRW8vu/DeAvNF58JQm9
         lRT3ySnp46YeJtO6UDQggHNqbg/0eLuCp9OxvB23eSot7ThyRXLujnzPzoS2ImxKyrn/
         REymFRl7/XqVLVOMyGMNhv3vsLJNWX0mXLYRJYvl8VbNmaNr7KI9yKzKETlWvbaJfqWZ
         r5Lpk70zuQNUMk0F8LGM+rvErVIAJFcVeH4oKb6bNGpI+wXrb7XMEkijXNJbu3FygZqF
         ArnwEtkgOdabM7Xc9RnatcBv7W0Z/M8Sb5iFujuqM1J8TxrRX4+xbd8d65nc3MJPkKe1
         0KKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796993526; x=1797598326;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oafN/LoNDiyBjdyIWZbkdxxZZ0CRHps4n0QdiWUFOHw=;
        b=UCmJ+3HbJIEeMrucMYq+ND+f5d/7isJuDas8F0UF3coVpJHROyxYKRGbf9amSNRU0E
         PDw8hqdJJshKStwcbAOYame2K0g0FYFGVDqMgZKQuJcoFtpIWzkC/x7mq41cuBVWSR3K
         a/Kd8qjc/moDx+jZFhgudK56l+K5ez3OPvycDZOUTN8WNE7mUD/d+5ak0Yyf14c1bjpP
         12B7Sl82/Yp0o6SQmfCJuknfvpUx6n359jipTxGkrPBKWNQKpq9773BLaaBMvZC3AyA9
         KcdQ+ynd7PJ8IWIjlUmhiQ63YKFbbSuSn5uvyc6etHy7EuDU+6nPwBbAs8728a53kFKq
         /4bA==
X-Gm-Message-State: AB4q+uE5koLYp7xc0oLYE8/A798qTO4a680FVvhE8FdA+gUg0ScXrKpC
	vqwPjGTeL7zZaP/fDgpdAz2s718wtztlqSOwlEiEUl7GOW/8bUwIAXIqiq3yezndrnpmZ47ooxu
	7+TnPCsOxx4WaTH644fr1YHqT/ERjj7hh/9uZmQHL/aYDHSulaatU3U4A5xvsrWaEI07w
X-Gm-Gg: AZFdTZdvGHWEG35P54k5WOb1dapNOuQUKWmmKk+bLtpgjmb8chL50YLPdRRSRfUTMD2
	q6qjWmkdco91DOs8aMFta7d6h9VxuaBNlUAdGKhja8b5XqZR34co91q+ay3MoEnC9xyZ/Im+dKw
	YP3b5W2/jEoS79HXPqsC0kj6FF7D2hJIjcO9V/yBeEmqmcvvP3IPsYVsLRpEHgfYJ6XlJ0Ul9vF
	2l5xsFJXZxBu9v44R4G1vMwERT4YKkhEjvTM4XYxV2YRQvsdND4qgiu8xl+fQMkvtK6D0yHfrvM
	zXthYCPgLEl4eiIzQxWpgNutR2mrfw9/0DpZMD8fO3+MC3bHrdwcKdfQH4VpVCJgjGRSRBrNpj0
	RBYiZ1zXRvIVii0RZ6AK3rZe1J0KRxkiJ213vlmjxCP/e9jknRyos/CZL/7EdyW0toSC6JDQIUb
	am61vVffzjKkUQfil3Yy4X+MWqud/pSiIsbJcLTWLKeWWA2Wu4sNsOw3g=
X-Received: by 2002:a17:90b:4a03:b0:3b4:9a2:9a2f with SMTP id 98e67ed59e1d1-3b8ba6d7c40mr2515190a91.14.1796993525970;
        Fri, 11 Dec 2026 04:52:05 -0800 (PST)
X-Received: by 2002:a17:90b:4a03:b0:3b4:9a2:9a2f with SMTP id 98e67ed59e1d1-3b8ba6d7c40mr2515163a91.14.1796993525499;
        Fri, 11 Dec 2026 04:52:05 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf488d69sm3627799a91.6.2026.12.11.04.52.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:52:05 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-spi@vger.kernel.org,
        devicetree@vger.kernel.org, Bartosz Golaszewski <brgl@kernel.org>
Subject: [PATCH] spi: dt-bindings: qcom,sa8255p-geni-spi: Rename Seca compatible to SA8787P
Date: Fri, 11 Dec 2026 18:21:58 +0530
Message-ID: <73c143e6ad6c724d1a7a27c7a40cba5f89cc9e0a.1796993518.git.yadu.mg@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX/yWYhjqW4Ta5
 whA69FObWabr4uTdJOvEAYjeH0WzhCf0fung0HPUdlTIt8uqjaXDxxbIvnIj6qnGYk/R6pJ/otq
 G1rrpiAnU6nmTAAqYuD4JzmV4loKqJo=
X-Proofpoint-ORIG-GUID: 5vOvJH5ZfioDrPs0_nPrZ6zB175LGAJR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX4TWrahQZWa6h
 4g0e0pj9j7Q0lzSDg/TgVmlFrPZAqUATJ5NPYckwRSyQ4QJ0yMzM8PVH8CzcdPinJjKvMH4Nbp1
 Fz8kUoJHK2ayx5Yci2Gzr1i2oZp5NW29bWuY/rK9CoKSyLbjs4x1d3olC4YKXRkUNaKGXgv43so
 SebsyPo/FkHkISgblo/N19NbbP0ptgSv7O3Vvgikv/aPsl3JGJi/bSMgqPw/JOorgMZsjggrkxS
 lZwee6J2QoQ3eIIe/nBI06ZQ9Ulab6ifhAZ16t60TIy6PO0nuAK76SbDBel8qC3DIfMMI08MiHL
 apSt+WF/ZdJpMDk4f7oAjCOxSDa/XQ/M7P0JDqCF3QGInvyGTdubqAFRzgap+Y3XCGSSGD1uVrg
 Q68apWMA9p19lkM1MGrdqcEirIh2/6Plx4rwFoaMZegqdTam9gwq8LiTcC64LcCGyuOJpYZj+tl
 hlcNVHDpRBnnIqy3Cvg==
X-Proofpoint-GUID: 5vOvJH5ZfioDrPs0_nPrZ6zB175LGAJR
X-Authority-Analysis: v=2.4 cv=AOscPQt4 c=1 sm=1 tr=0 ts=6b1bf1f6 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=mCTc0ofCtbTkP_OFR8AA:9 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110051

Commit bd27156d0b85 ("spi: dt-bindings: Add compatible for Qualcomm Seca
SoC") added the "qcom,secaau-geni-spi" compatible. However, the
automotive (GearVM), firmware-managed variant uses
"qcom,sa8787p-geni-spi" as compatible with a fallback to
"qcom,sa8255p-geni-spi". Replace it and fold it into the enum with
"qcom,sa8797p-geni-spi".

No devicetree or driver uses the old compatible.

Fixes: bd27156d0b85 ("spi: dt-bindings: Add compatible for Qualcomm Seca SoC")
Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
---
This replaces the v3 posting, which was sent as a full patch after v1
had already been applied:
https://lore.kernel.org/r/496043a7003917719f7eb8fc77ba4a8d22fc9de6.1796843568.git.yadu.mg@oss.qualcomm.com

The Seca SoC and board device trees using this compatible are posted at:
https://lore.kernel.org/r/20261202-seca-base-dts-v2-0-43d1951f68e7@oss.qualcomm.com
That series still uses the old qcom,secaau-* names; Bartosz will post
its v3 with this compatible.
---
 .../devicetree/bindings/spi/qcom,sa8255p-geni-spi.yaml     | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/spi/qcom,sa8255p-geni-spi.yaml b/Documentation/devicetree/bindings/spi/qcom,sa8255p-geni-spi.yaml
index 7eb8b02253f1..af9ac24debe4 100644
--- a/Documentation/devicetree/bindings/spi/qcom,sa8255p-geni-spi.yaml
+++ b/Documentation/devicetree/bindings/spi/qcom,sa8255p-geni-spi.yaml
@@ -14,10 +14,9 @@ properties:
     oneOf:
       - const: qcom,sa8255p-geni-spi
       - items:
-          - const: qcom,sa8797p-geni-spi
-          - const: qcom,sa8255p-geni-spi
-      - items:
-          - const: qcom,secaau-geni-spi
+          - enum:
+              - qcom,sa8787p-geni-spi
+              - qcom,sa8797p-geni-spi
           - const: qcom,sa8255p-geni-spi
 
   reg:

base-commit: e73827450243c9142d17aea3e806e45116e0f629
-- 
2.43.0

