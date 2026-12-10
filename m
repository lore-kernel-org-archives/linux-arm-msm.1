Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796877851;
	b=DG7yHJ3s+kO9+LwGPI7ClxXMGVXrC8fMmeUWHYDZLYbPAT3KXO68nJ40FxOJ2X21BB0g
	 tf4mczdf3cSjowGOqSB5AFHBQ5EEm6iVKfhHAI31R1DBDPPQplPgTJajVFF9IgNnaz/ZX
	 uJ/Zw7KWIN3orwRqHHPmRcpdH0uPMU29usYHL7v9Kk13EuhASYZGsJz1VLPLrf8RlUFHN
	 4eKyOEdw/LHVuBM1cTzc0YniC7nxLgjW4vuuOqaU3FxiPVKSDiZnF/juFwaF825arvzTC
	 GKUjQoxpsKNyNMDQ3SISgshH+kaeKhYLUyTaRn4G1UVxa2PbcN4xnmd1/FFBFf6xxbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796877851;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Sx2NOvBAbxNTr1/5yFyAem8hni9zVBm9+wr57eLjMZg=;
	b=dnZ5lXe9m4GqaCPUej67I990YKI8FZQL9vUtRM8wbZrrlhqpHifcfLjjlI0h0or0HhhC
	 Tc2Zr+cc89HrBkib7ZkyvNCvSz2fdCGmwfBGbU1dTx/md4iI0P3CryPUG4nE2Oc3v4lPg
	 BuWWj0Py5ysHRsPP8Dj7LTKnLKyEmrCacoikE9MK+TMde+omsJFQqJsIu89GEY9EtrzR5
	 fffqIOdvwoKzhmnKk6Ol2WkIW4tktHSaor2r2+CnMjnsXLYbDVA163U/H8dvavJwCnsDR
	 NbT3wdYrnKGDTc8ZfWAFbEUy8PS3j9WSP0qupae/Ohz+YJOOq5dXiRG2e+pEuXpvHPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FHYkDwhF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MGbPmHOM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2B14606A327
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 04:44:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2B14606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FHYkDwhF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MGbPmHOM
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA3sGtY1658512
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 04:44:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Sx2NOvBAbxNTr1/5yFyAem8hni9zVBm9+wr57eLjMZg=; b=FHYkDwhFlJRcqoS7
	Nn3eEwM2oito6h5Yx4wJyRMIEVz3o/YnVbfh72IELk8p5YY4AoZnTDsCho/ckMth
	V592lKaqGj8VbRBNCuEwq4dp8kvw3ADQ58p3QgQyeFryymcpUtGWPZZ9glrgMhv0
	g+fGEXeOwqFc6ZRQTK205GlSDLeneiAOSw/rwJRJYYFi2tzuPBhI12DxcxRJgaZN
	QQUeTawXTWnvs+Fft5LwynR1B2e2chGhT8hM8BAdb0T3uXF7yKRTX28TBrFNo0+4
	RgVatvThEED/8oEsmxVhYRvBKY6NgrKfLzY3JBc8UKq+ZM6LIDJKqfPro1OyURAb
	oYz1Og==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8xvb7rd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 04:44:09 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33713e5e6daso2589231eec.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 20:44:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796877849; x=1797482649; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sx2NOvBAbxNTr1/5yFyAem8hni9zVBm9+wr57eLjMZg=;
        b=MGbPmHOMFvkJNYbnuE8DyPJg+h6olezb4kG7qeuxWhuyRSubGq3/4DEtPDpr1/n3//
         nlZk7VPSjLU5Log6xTA7OVXcC1/bkMpF6sLTpSlJ7cRjl+twDzxUwn3pNRzKKTXtVZHS
         +pcwTVPugCrWiLcJgYBXzIKzMmf7F8yG89dwmik0370mnca4U/Oa3f4gN7uvM+ou+t5w
         kHgCaL5XGBHC8kHnMHyjryaxUOD6ZhwxrSo1DBssFwRc4dp+7jXkqgmflc6QiRqkgZVR
         4rqQYQ+4EoAESTXxzZuYxVotGrY2NmpT3g2zwZSj8KyntzDvTg1QLzYDEK9JeJz1Zrzv
         eEDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796877849; x=1797482649;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Sx2NOvBAbxNTr1/5yFyAem8hni9zVBm9+wr57eLjMZg=;
        b=Pa+/EAzRlp48b2m4iSVeSwOufu2eQe9P+7Zl+rwhmgP1MS0SCOze8s87nBeDpIqi/g
         yy2ChXK2B2sCRoYRbs9yQQRBlgz4+BRM4yc1c73R3BsvmUMzmvFWada3FBL4G7swrUFL
         AJ7X0dk1DhiEKFWzm75QNsE6R98exgui+/VjOtvVyLEX1A0+thfNYSz8ii3GUDU4QCO4
         siERWP4mO2ybgqTvjg65IUC4/msrcOQAnlNdLS8ATotQ+jilRYnM6jivMfqZyOcK+M8L
         QulZL1E8udjq2gLE2Ef13lFjIkgKzPCxK156HamPTtbysTEfWpgemOBBCjDKOXdmdhep
         uL4g==
X-Gm-Message-State: AB4q+uHXUaU49DP/VjHF3lQR1y1dt+qAUxgfixF0HnWp2gfflnUBXN7R
	FpNKDjJpZLO+T8wcHvmJ583L+T8ltwq1OhlhGnZ71RNeY+e9Ey9SRfDb3Y4/YwnVtA7qAXx1bbo
	GDhuZp9/jfN4neMP1Vl0Z1gTmW5AXLu0i2kdDrv8tv4pSs5oSMasAwmh7dH6LuaC5CwnWxrydA0
	KP
X-Gm-Gg: AZFdTZdwaKdrl+hrZF6m4SQAN3rvYAPQVkHhg7vkDKV6CWc82tBe8NKvukTl8LWdAY3
	TfwTc/tbGN+BGh1qlh3/wgGBySA8m1gRKCcDRCwFcH2zgB+TeGG/yJrJSm8s4o3JO6qyfvnmmhX
	rBCWfg1jDbVdJ3JXWHXoI3YTV1itsSzXD9y4KZMLlCHIrqkGdLEHES2xLnciRErKssfaRUJUjoT
	2+4Y8t5/vRv6C+pIAsutrQ3ZORYHv6dIw0k1wKhkBLcZGbFOtwbGO7T0dnlIkoWIpVEiBowp+jO
	/ur5bmj6p6vBYozvaGuY/4+ZZLw2/ooAW8AOEwurUlnDsu3IGTz8riUpOeR8vi5F3+772WzwGnI
	OvYlYvvR6ACUcGzZYYpFPTxoCNUrGEUVNI9RTcA5/0bt+CXhLyXtNMV9SxWo2qoy4tVG4WkNf0J
	YTw8Bve0tY1M/UDt1G9el7GSRIqd9sQ1VCSk/T1C78096Rmy0h90o5fu8wk8XNw89tZ2+DQorc2
	OgYlvRoptAl
X-Received: by 2002:a05:7301:470e:b0:387:7161:6326 with SMTP id 5a478bee46e88-389bc5d2ec1mr4074137eec.18.1796877848585;
        Wed, 09 Dec 2026 20:44:08 -0800 (PST)
X-Received: by 2002:a05:7301:470e:b0:387:7161:6326 with SMTP id 5a478bee46e88-389bc5d2ec1mr4074112eec.18.1796877847888;
        Wed, 09 Dec 2026 20:44:07 -0800 (PST)
Received: from hu-kathirav-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc42f3sm13243617eec.24.2026.12.09.20.44.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:44:07 -0800 (PST)
From: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 10:13:58 +0530
Subject: [PATCH 1/2] dt-bindings: pwm: qcom,ipq6018-pwm: Add IPQ9650
 compatible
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
Message-Id: <20261210-ipq9650_pwm-v1-1-0641124dc69b@oss.qualcomm.com>
References: <20261210-ipq9650_pwm-v1-0-0641124dc69b@oss.qualcomm.com>
In-Reply-To: <20261210-ipq9650_pwm-v1-0-0641124dc69b@oss.qualcomm.com>
To: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        George Moussalem <george.moussalem@outlook.com>
Cc: linux-arm-msm@vger.kernel.org, linux-pwm@vger.kernel.org,
        devicetree@vger.kernel.org,
        Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAxOCBTYWx0ZWRfX8mcHoZXeLDnz
 u712AvWiKpAPpJmwkCkmSuhMkdaNRU5orX9KmQmielXOl+OXO/zkATsTRgX9GrJYp8qAkEoALAW
 ZTomQSh6I4ew7YKPQFUa1HZukwSBzZ0=
X-Proofpoint-ORIG-GUID: _ZQTo3WR86mBJBAOFOpCu_uKrT61esRG
X-Authority-Analysis: v=2.4 cv=Is6L47/g c=1 sm=1 tr=0 ts=6b1a2e19 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=QOcQ6_y9bndPR1DPzJUA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: _ZQTo3WR86mBJBAOFOpCu_uKrT61esRG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAxOCBTYWx0ZWRfX7IGj21cSyNB0
 nJS64uOorTD2ofD2+o9mgwgTWKd9oR9JM3hlZoZw49F/EQHNghQiafSSkpx/jq8pM4J4zYD4nOT
 pLWwI3lT3jF3otpVkMmO0MRTHvuc54ey4k/a7GhncEwGKQ60RA7S8JuCdWwOCy9DsdvzTVRWB9v
 wALMZkX5AGegph4l/hz8eyCVTsBdBQpp8orgHC6KohDN3ZD0cJ735mOcQlWs93ubi1j4+ooaEsl
 jyrHWSaVNJ6WFK0hKQagz99PohNiugbwKf/dD/bHUOsRZC25aPVfX4tKcD5Cz2N1fgD/JFBXp7y
 KHuFoeeebMCtGHN/u5fTzDoP8aMvP3f4uMTSiypbHooFt/PBUDjhatd+r0JMLaeN/iDK6Ghusou
 2mpsTSWulpZaQgjkNB6ymwoj6ly4s3kKkH9J7z1BbtazDg/jOLb78BflywH9xoHqOez6TVtTCh9
 5nbV955yQGkaAU7RSqw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 spamscore=0 suspectscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100018

Document the IPQ9650 PWM, which is compatible with IPQ6018 but has six
channels instead of four.

Signed-off-by: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/pwm/qcom,ipq6018-pwm.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/pwm/qcom,ipq6018-pwm.yaml b/Documentation/devicetree/bindings/pwm/qcom,ipq6018-pwm.yaml
index c6b9004dd30e..9bc569446538 100644
--- a/Documentation/devicetree/bindings/pwm/qcom,ipq6018-pwm.yaml
+++ b/Documentation/devicetree/bindings/pwm/qcom,ipq6018-pwm.yaml
@@ -18,6 +18,7 @@ properties:
               - qcom,ipq5210-pwm
               - qcom,ipq5332-pwm
               - qcom,ipq9574-pwm
+              - qcom,ipq9650-pwm
           - const: qcom,ipq6018-pwm
       - const: qcom,ipq6018-pwm
 

-- 
2.34.1

