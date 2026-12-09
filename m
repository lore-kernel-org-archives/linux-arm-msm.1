Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796780728;
	b=hIsXeKJbZGoq82tdzr/jzdIvV3LWsh+3XSYk/ESYSVjMFxnAo6h//J5m62Xo6mHJyRBe
	 7G+4wXQO/1h/Uq9jzHn+alSEJ4hZcWyOXZ/+mfZdCBNq9J3JnS+qdcSl4wpDkdji5zIE0
	 +xdJffWK5PQJ8AWrF5w+ktaevJb/fHc8+Zm+B4P9/MJRFpdoZZkbDMEeouehN3RLJNOU/
	 U8yfzta4kNJ7V1FHdITmJF/gaTLeqZGWFM5KvA5aO8Ip5fDXpnugxerSUbZK8qQV5e6YN
	 7XTFz3k58UF20V3VSjnObOhFBdPP4H+bI+9qkrtwOd0uL6/nggbs1PyrRB+6u/4nWkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796780728;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BWl/xAYQikpukswV34CkHwegQbk1x4jN7ZLVZlA1bDw=;
	b=cDRu808MMJYBDQdeiATtlhbFBWlTdZjlSbhrlR4tO5TVOuJRapI4IDK7RZtFyCi1erdr
	 yshMw81MpK92KvxLS+2MXiuKhgdvs15+onqnrVr12DVAdFVhuOUEv+7HEZF+m3nogFslk
	 vCFOU6Dl08pYMvq5eBmuhxNaTuQ1/vKKX+AHF+HKVwnhmW//4Sz1NaL9pCnVUOdaCQ6nn
	 VQkPkJcir87eajtu8AYkRHEEgbJ1xLgU5rLMLJosZBMNua7/QzK8OieFtGFUDX70wckV2
	 Aq/mHMNDlVp93d7rwCm10da/7rnRqInuXVJ/neDbYdmIU3/wf9u4DY6S2xllRpGU+eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dDeg8sqw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MKGr1lKv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1705606A31D
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 01:45:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1705606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dDeg8sqw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MKGr1lKv
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8KjtWi495240
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 01:45:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BWl/xAYQikpukswV34CkHwegQbk1x4jN7ZLVZlA1bDw=; b=dDeg8sqwQMzCzwCp
	EebGKYXnZbbupoGQPv2Pl/Gd0csUY74WzbbNt2vavQXOBwtucQsFVWVupQXi9SNO
	nZCiKdZ3IUWgQUC/7P/qGzgzut9tYL1UETp90caAMQIUu+Br5pYZOQ89yUzt3s5A
	Sx5S005yXgoq25Zntc2O3nmMSUokgCS6iwfClw9LdJ++xQ5wlZu1K6MblU94dQac
	xs6R1zkzUf7dtumlHrNSKwHSExutwj+53hs/u7LsWwWWohbUxVDqt6kLfUZxitaw
	jwr/G4iGcxDWWutqfx+NOMSE1XiirCmZ+zbx+ySaEcFI8aBN14dH7Ir/kxodNGoq
	adPRSw==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jej2j2wt9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 01:45:26 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f3fd180b58so3505525ad.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 17:45:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796780726; x=1797385526; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BWl/xAYQikpukswV34CkHwegQbk1x4jN7ZLVZlA1bDw=;
        b=MKGr1lKvwRUdWwk3S5SWVZpH8kutdi6wsNJnJZe1RpHMRXiGvxCpWCYLuBs/Z6eEfe
         Vs61ZBDvfGuwMExMFddrrKJKzq35h0lA3nE5QobQzi5IVSR+rwsQtESc3lpU4S0n7761
         M5POouayg+ksrE5XyuPw2GeQbayktdsixqGlfO2JVr8oXimmSrqZEkT5OKKUZc8y3/sb
         s0RdzZCjSVX67/LeEC3HdEqjljOaULClA2BxfeW1LCacPRi+BjL+V7/PymyKmQXjNGeT
         cmhxjVxlWGQS5ur3jr42oVrxQnmXQoj7W6I3caTTy1ykj5DBWX4g/kHC/E4OvSwSAh8f
         ED1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796780726; x=1797385526;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BWl/xAYQikpukswV34CkHwegQbk1x4jN7ZLVZlA1bDw=;
        b=eCwMbzfAdzu12h2y1LhPB63dhqyZiOilVhj6lOXLh3+eMDYCqshKgmu+ktphALeDfg
         sDusdXKsb8dlXHDNaXjfk5V+ZsL/6ipXzpngLTz1xEyNdtI3OTzUOQEFMHsSaXurdKX1
         Oa7K+vHpIYaWhS0Ma74fNkSv/zD1gB6sB/9tBeFNsL9FsdJypxgWxBHtuFcrz6ZvJwsE
         yowJOxMHSZYHT7b/TY/21qrVNWR1fUUvq9T5L33JjoTemB26+7VhWUlRF37oE8NxqMtu
         bzNYcIEU76sPrkZiEwmKf88y0zlXHFDPD418VC6dkZLxLpcWzvh8seFHYLJbA2ZJJ1vs
         Tv2w==
X-Forwarded-Encrypted: i=1; AL+hErHbwtwRTGkA/BVIKDpOyOo8H7XzpUm1wNj43wQPdaetdjxOkgcItkm642jDJ9msRooaDLDpokaojxjwLzCd@vger.kernel.org
X-Gm-Message-State: AB4q+uGnIGHIXmjatm5OtpVvBGm4XpxajuSKO+x0QKMbQJVGxazv4Rpo
	l9xUYOccoVwvhnsCZ3hGjDujdvqxII7ld0H6nK7Tu89wsLvqDHnizIZ0zwn3E17OeohY1DOQY/c
	kCEUKxcreNplI1baR9mDKy5REiWgndsdZ5hWjsJyos6L8Sctbeo+5wOAqhnb4Se3iczzbMjTucv
	MgMzo=
X-Gm-Gg: AZFdTZcBn9yy4nYGhxgFUUlLNEqGuSjcu4WxU4jnBALAW9PA+0wm6k1/WOcU9OgAstO
	lDAwaZuUjj0fBGVn6ER6ifOuLuoOcGUP2VOaS05jSKzcEqtrX6iWVthuh4TCGhNn7YHIwFdU/jx
	C+awgvqFST63XstKpVCKxtyRTzL6DyaM7F9m5i/YVP8HAq3NLUa27zKsxik1Cx/pY4VxQyfogWq
	GlvJ8e6gLHEYYXzNr0s/0PXz3nfVvjIaphPhSBAFFwOgshB2cmLAMS3K45DaqaTs6Zopu+kKLjs
	lLfPsyzOJ/Ijw+QGS0z2DtVRL0tDOGD+IrbRqsROWJQh+tuSOD6Q/efk28kSchA56nfROyBKoDw
	C+s1Zknhiawue4HaCqeEEMUYhKanpdb69M+Gub7KclQVHfL9o198r2qiw08DW9zbn4g/7GsqMwC
	RootZE137VV9KDfbOtbid8NHZrrhVqaCUpMHU=
X-Received: by 2002:a17:902:c404:b0:2e9:66f6:7894 with SMTP id d9443c01a7336-2f42c427c46mr12593125ad.40.1796780726153;
        Tue, 08 Dec 2026 17:45:26 -0800 (PST)
X-Received: by 2002:a17:902:c404:b0:2e9:66f6:7894 with SMTP id d9443c01a7336-2f42c427c46mr12592815ad.40.1796780725691;
        Tue, 08 Dec 2026 17:45:25 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5c31sm4794575ad.16.2026.12.08.17.45.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:45:24 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 09:44:47 +0800
Subject: [PATCH v3 1/2] dt-bindings: arm: qcom,coresight-ctcu: Add Eliza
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
Message-Id: <20261209-add-coresight-nodes-for-eliza-v3-1-27c6c426b49f@oss.qualcomm.com>
References: <20261209-add-coresight-nodes-for-eliza-v3-0-27c6c426b49f@oss.qualcomm.com>
In-Reply-To: <20261209-add-coresight-nodes-for-eliza-v3-0-27c6c426b49f@oss.qualcomm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
        James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>,
        Mao Jinlong <jinlong.mao@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Jie Gan <jie.gan@oss.qualcomm.com>
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796780714; l=931;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=ArTSBd/bxkjIQv1WNpNT2HfPPQSsnkVO47G2pj30KCE=;
 b=iOPG+4rjz/KHUFpDBQIc5w4/Eq5q2vI92uZL78EebfI19HR+3C59MSKz2jC+c3MCnKXYoGGql
 NMCRLvH8DimCzfspOJm6eet+aQ+Y1lX1VHekfj9S+Q4/fjqCTvd0i/V
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-ORIG-GUID: q8r-9O4VNufzcIX96qljx3BnpN9mqjwZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAwNiBTYWx0ZWRfX2kbKJSs4FMZU
 SuPBVPvcxnqvCNrwPWYx3EuuCSKclevNgWX3dmQqsDVX7GlxP31biPDs25gcBmkUg5rEEvxtlCQ
 5/LlGNgOY7a+xGphWvxT2Lp7CSmVJfkGaBmygVTPV+XDMeJQ9cTVRgdc0ctcwKbXBJo1pCaVLwY
 vkudayyrcls/h32ZVELB4/z3et/8qiP+MYF6Zp8/Iy/3BcReMDn6D8SDb8kylD+BMxslD0Qv2bd
 Oyt0pRc+c/KFwNy51FG+cCmWJyyK5kMYEy+/CZj4wuMeH02bOXmxaCIRudZDn5dm08wEJX5fCYy
 ihz1bjP0R6cn/8dDH2XPw5tOtkaiyH8KAH1dw2E781VxgGpaLv4qyYsMlmrG5+yaSAHlsuhKOU4
 UufhifFeIMvfE0sbJJRW8WNi2F4K9vMTEAQCA6DxbldDynzQUM90Uk01//CUUZCRbt15OqkGPZa
 taZrxLe9EVLvoaKyQOQ==
X-Authority-Analysis: v=2.4 cv=XI+l2ghE c=1 sm=1 tr=0 ts=6b18b2b6 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=iCxfB9uofQ-l6sdUC70A:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: q8r-9O4VNufzcIX96qljx3BnpN9mqjwZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAwNiBTYWx0ZWRfX/DobU6yH+8/V
 cBNFZCiNi5t5aVaQ3NuH8KG/pK5fPVJtDuxJZxDTN8hb5aJTqauKfuo5sOC1uKQMK/cL50uvLZ7
 zqrXxRufv8Fan8z0Qgdrsqplv0o2p/4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090006

The CTCU device for eliza shares the same configurations as SA8775p.
Add a fallback to enable the CTCU for eliza to utilize the compatible
of the SA8775p.

Acked-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml b/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml
index 335a8e1a5a9e..23b290c097f7 100644
--- a/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml
@@ -29,6 +29,7 @@ properties:
     oneOf:
       - items:
           - enum:
+              - qcom,eliza-ctcu
               - qcom,glymur-ctcu
               - qcom,kaanapali-ctcu
               - qcom,qcs8300-ctcu

-- 
2.34.1

