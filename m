Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262961;
	b=MgjtH65Fu/Q1XVFeYUL1ewxvn/Gtwz707tSSCub821FIHPsrnLFkxEYs2bDDbO/DEqzy
	 UJA0f7b3yc+M5jyDRb8xsZSRO+JwwbWr9KSJ0KrPi/nER3/mdAhf7v/jlsFMPOhIFuu26
	 AUFpEOxFB2ttGbisQYBr6xflXRQomislGGWJWsvbxBXeXPVhPq4SE9v0HuYeN0aAIIkCa
	 EoaOxDSQCh23m8q83Wa92IYu+PSgXvJqpcYBpUsyTVbK2Y7LUvIV5HoTQUufhxHt8RXSz
	 T3POpkS1oMPybcyd39ITVEmvI2Vth8ICgFYHP6yOkquo+aRTy5ER2IBMIE/L7OhqIuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262961;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=X7tWRlNHDmfn69lUH/wo8v9fVKCcd91eTy9Ww/liaFc=;
	b=mrZp8SQupj8+sFxM+yWftYFpPqhQuwGsUMWjzd5+xpzLapi6hgWqgkRyZDutvZwa3xq4
	 iJwMTTsIKbdMIo9MZuZqWVcpe9mn2q9NLsbKIm+eChZqO2CoxRxw2JdRe6S13C409FUKy
	 0aH552N6TV1bfSZHrKKt9DVrVCaEeBc1uwVtCSLHBh14X5uqAEvOg8/bV5Yo0Z+591sbB
	 B5NsfjwU+iFmcvHjRDX8cav4iOs/OjVNWDu6as7o3DKaL0xNzSyIueiOwDth/Af4QCLJl
	 QHih3s0kRgvMy1lRZcTcCV05nvj1YboPIS+uweSt9i00PcR9q5WP85XcqIP7yuDnhWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OMwdiFWm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vpg7DzEW;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1830A606A327
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:42:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1830A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OMwdiFWm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vpg7DzEW
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjw9e2297412
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:42:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=X7tWRlNHDmfn69lUH/wo8v
	9fVKCcd91eTy9Ww/liaFc=; b=OMwdiFWmfLnKuJ5SY/3wa7oiM6SmIV7CFjsWYE
	LlmO00ujnOf30PJkZ9ca9+cAAkqZe4lCuhyinrZIeW4y5Vd3iZKNJTANLhe9xISH
	NWb+UhL9W+2BPnE2gecaoYPGRjVFyoEoJmMtF6rugotmfNbXzDGEZ3f15m+Z6yui
	5XTP+LyrdCk+rr9DHb/eiFmteslrFArVf6yfLRW0+5XNpd3epO018XVVSMgtKgC+
	KSPUSMTZUr0cx50wJJUvnxmBSQkoxLKNSfrZoS5SkYr4YTXvM+vExXhekQEULIgK
	FkQufPmm88NaHTAnW/0Oitxc5TBnzLp+ei61BDQ8djzMn1eg==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdnu9g9t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:42:39 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7db179783f3so2870794137.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 07:42:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797262959; x=1797867759; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=X7tWRlNHDmfn69lUH/wo8v9fVKCcd91eTy9Ww/liaFc=;
        b=Vpg7DzEWsxuyBywGQWgitrbNyVOQZ3kiAYTa8HCCNgTi2jc0GtNvOXI3yCcJaDtl/h
         aSV4JRvkEuDF9zuKxknggUojemkvJFBhPyfGclBPZ5AS/EcGpigIotlDl3p8o6Ri+uyc
         EkNkXDvWNUFSCH11tGoNb1xC5tAU9GdKeKtfZdCatCQ5QmYO/MGHTj8nMSAJdT8IrIbt
         UYmnYOOlitEdjGEVeaBmS/CXJwadmD817QUklwqv8+6JCaxrmzpq9RnVKJiMy6CrMSqD
         j9P57JmqmCyNyc05ZwAty/N4Gjb1nCTajVljQUCBROjsPjzaPHWC5dtyoFG0N5M/EFYw
         nt9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797262959; x=1797867759;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=X7tWRlNHDmfn69lUH/wo8v9fVKCcd91eTy9Ww/liaFc=;
        b=SI3P7BLeOpiBHEA/xiryuuNcstf2ZNtZzkENq4+wMgw4EyEDNajI31ZuIlYcA+t3sn
         a0JO+sdJcq+iXBlr4/R+iRLMsvRFNBglKqBDSATF0FlKwkPLFc3clfUeWDQk+jbn2lRW
         IlKbvzYQMHsEZ/T3RNQf3YpuWdMNQ1OTmUeH5vB0CjChJ8A/UeOLLh2mfXotkBbtx1tm
         r744z6d11T3a6Yeep3HiZunfJSyAr4DYtj5e0mRHa75qCAnNRquwcGT4c1oYcAi+VEG4
         b2mO+IcOI9rHuhsUJAJjl3k0zVXZCHXo2UbAkbiH1MCiYIdSu55iQuGzOovTVA5f+skm
         RgIQ==
X-Gm-Message-State: AB4q+uGw8zJ3XpHD8EanXgPdpbyB643MqNeqQ6SRlUXR+qrGQrfY/eRU
	M1bFXaPYU84jl+mhxW8kL6ygAZpc0mSeFMViGnoi+2RQCgm4Qywprko0vd7zcpanpd71C5qaDPx
	mWy7ohq/LWbWqq45gvBJ8SP5VHHc7K/s1PWxrQ1qQ1kULMVEq70i/kyZY2Y+HeDBrXCQg
X-Gm-Gg: AZFdTZe3C8wk15JW/xsJRFU+BNVD1/56fQkmuOKFEpF4e3QZQ+hBG4Gxgion3WJQU2U
	FzY2KBKOIrtaOSCrX13kUBq6rgJT5KU/ituEN0kqGMPnbbSGJofXRxbVRpMrHJ2shINIX8DofpJ
	DMEFZRq9nt4vS2L7V7djOiMBFOmN41cZJFQjj5w8iyHvZ5Vj3ekdnelavFbaR5hcmumRoynrT0Z
	4dKmpCXARzyzU9khhgOjkz+52uZsJTfU7xDWvB6HU/IYREwyWPVsYYb/8Zqljq4RjsLWSr53D6A
	3nRuSLVwg0ereqGs5B3c+CrwxvZLR2seqb6ej+sxQtvBUYxkqjpBO9eu4o+KCze/mPh3t9/mXgp
	cH3TemSX5BX1+pV3Ls7w/KWkq+DfzeHH9BSZJZWiQkCIH5pjC3wVeNbakaEugUOutJr3B5CIU9x
	A3wFrk8DkRuTC/M0qxTo0UKSAcBJBD0ojV19Wi0pLlTM76Np3NVSOX+qDQTq7hid2b15d9B33QM
	Q==
X-Received: by 2002:a05:6102:f88:b0:7db:2bac:bb45 with SMTP id ada2fe7eead31-7db8e1dc4eamr3509146137.26.1797262959243;
        Mon, 14 Dec 2026 07:42:39 -0800 (PST)
X-Received: by 2002:a05:6102:f88:b0:7db:2bac:bb45 with SMTP id ada2fe7eead31-7db8e1dc4eamr3509126137.26.1797262958859;
        Mon, 14 Dec 2026 07:42:38 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e873ca1ed7sm1747629f8f.19.2026.12.14.07.42.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:42:38 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:42:36 +0100
Subject: [PATCH] dt-bindings: misc: qcom,fastrpc: document the Seca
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
Message-Id: <20261214-seca-fastrpc-v1-1-9df1da1a4912@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAGsOIGsC/x3MQQqAIBBA0avIrBNUMqGrRAsZx5qNiRMRRHdPW
 r7F/w8INSaBWT3Q6GLho3TYQQHusWykOXWDM26yzo5aCKPOUc5WUWPymHLwwSQHPamNMt//bln
 f9wNTv8PUXgAAAA==
X-Change-ID: 20261214-seca-fastrpc-cd5cdf7570d2
To: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        devicetree@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1239;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=WaM0NlwSOuxjx7yQb40cKjhQupHohVxcEJxj3LGEaoY=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIA5tJq297m6T1Lnb4cxGmwB9HOsS+XaMJhCHM
 NwTC2sDy/mJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayAObQAKCRAFnS7L/zaE
 wxa1D/9BazDcDTF1vMeyUlDqBFgErRGwMXDDEo8qAwM+h+TxOIsqRvwSifcEyWKfHBJTZZyiEwx
 CKQz909QKkcfkcuO9fZw1Q1XAXRwGuTGm1fl0/yuHwRcCHlG75AdvGlcZEEeUuDmLsw4y/+NcPW
 OY8fbpTX/48RA5EOAOPMhx2qTqy14UXJlXcqedKq8BpMfa+DbKBqPdeg8kL4/leDwHbvZxY4+Uv
 hkTcvgFzSaF6+06yqE0nOo33YZ4DfW6+QmoS2tXabRoqEI73rWxbvb/usnUVmICKY7qJjnKM9zH
 hj3TUrzJZpVVI8h4UEUV0YLiDN8xDBVmeiuvGR72jp1jcg5u7gVzUxPSLMxS4CA4HT8pk76P/UQ
 HpE8Xq+e3JSOQGS829tFyFCzCejEwjPou662H8owTHUZgedbr/IIJUWPULbUuuiDwJjkmOHwvQP
 aVbKpEHOn0RV6TkI0wIhCGzRJgWbwplDnYaLVouF+X18hTDgTZLy9MvAb9Wo+J3CseXbCY0dFZC
 60TZjkU74xanHTptNTKerkJY+6v8WFtO0zMRHMt+d1DcD3ptMaQL/XGma1tzl4j3v/zhjH7uGBO
 2DuRtRR69STMPSFVp48SNmMe/yyoPPQugogPa913CXwB1ExMkJjPIW5TZDm5Y4R8hdpmJFnXPIx
 wnd11LHd3fQ1/NA==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfX5EsRoY0t+zDS
 O86fF7P8P5hIAjBFDBQ56b/OeFHx7HHx9L3ooLrxb9acZMjpCKSZEr2k0Avn7ARcw6/h0mgWzOU
 IG+Qa6sRD7HpuoPfP6CitzjT1Bk13oPhxGhOOBM+60hJL2P3/3hHGulMPYZOmvOR7ZQ6neve8+A
 KPd1zrbHgbsMiK5ZtZw49FxyumzIws9fgwZwPyc2NK9/OIYiKCKaAWJTEkhE3Ufiv4gPK5hEtqc
 uQqDE3LlD+kb7eZuUb/6/Rd4mLmNPbBx+h/RuzVZBec0H8ZJisD2oZjVVWyaq0/pxBnePudBRiC
 2fWJ3OHTHaIu2+15ex/L2pfymMut8VqKsaoZhaP+X5ReKLI0oT1QM9xQNEtMh2TLYFyolttvoNq
 qigQKQKIBIioGNmJ2O+5PrOw5A6QxxRr8Wbo8x7svnEcIFRoKGecSFXAFAEOW4td5L1lqb/8shS
 ZVAVn7BMfYWbRflci3g==
X-Authority-Analysis: v=2.4 cv=KqzYSmWN c=1 sm=1 tr=0 ts=6b200e6f cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=VrhwwvcxYFQpEoXUakcA:9 a=QEXdDO2ut3YA:10 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-ORIG-GUID: JAtwO5mcii_b34X4zRpOX4cnLrnIdYzn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfX/xuULatUj/1H
 tg42AXhG4e/zyjzbK5ZLIRLj7ae29WkyPjLSSLWaeLjzyhHsuErYd8M+J3+ThYPAz+/2pw1oexo
 qJW7CTybQFZ99RFhsjmFFr9c8tugnSo=
X-Proofpoint-GUID: JAtwO5mcii_b34X4zRpOX4cnLrnIdYzn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501
 bulkscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140062

The Seca compute DSPs expose a FastRPC channel compatible with the one
on Kaanapali, same as Nord.

Add qcom,seca-fastrpc with the Kaanapali fallback.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Qualcomm Seca is an automotive SoC with 12 Oryon CPU cores that's a
slightly less powerful cousin of the Nord SoC.
---
 Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml b/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
index 6db0e95475dba3a8fb4bdccedfa4ea2d4a5ccabf..2af5dd29f57ebc6961e4505ce25da3249a0d7c4b 100644
--- a/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
+++ b/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
@@ -28,6 +28,7 @@ properties:
               - qcom,hawi-fastrpc
               - qcom,maili-fastrpc
               - qcom,nord-fastrpc
+              - qcom,seca-fastrpc
           - const: qcom,kaanapali-fastrpc
 
   label:

---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261214-seca-fastrpc-cd5cdf7570d2

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

