Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796846419;
	b=KiIIXRQzBq6XTydKomby+hnGLOZyeQgygcIY88mVlNEO+Y66fTMDrkYz+u5dbGaVnZn8
	 3VvwM5YCMYpcpBFQOgNH0WgdxGecctoEdABAbnJC/qFCsCzTSMNATWdTTarv5eedwbCSQ
	 1SE3Rlno/lBgXtzzaa7c6exCxdKdXNTYA1TJ2F7b6EnKhmFLwDARkHkP709d3I+lMVFEK
	 WDuUCeUTIxvGWyIzwqaPYHxZEzNqh7HGpd0Hfo234kBllb3P+WL+p2ZU5TAPDwkiEhkW2
	 rMWwiloN39BU7Im4Rjigz9KIH+rVTMOFDMmYGfrJSJfi/aGbLgDnhbdo2rOrnKY/3Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796846419;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xC8Q7Q3vk7lFwT4K19YwPIbsC5BOrj2BcbsYflf++cM=;
	b=k+QFi64dHYfi9flWmMdpkMrMOy5+jmX60HoDW3e8XEPetxsJiT16mnv5AbttUP9kOko8
	 BzCtCP2J5fSl+6rxqPTcNmknIdjOmmS9QOTc3Ns94AUvC5PNm8AzyQu29JBiYp/FTNORA
	 LSxtXcYU4rPF2z4S9HgbZzQTnvup38x5K5W47VwN7WBIiSNjR7zN3SiRVVd93rw/Yp3ML
	 O1rBsSFRBz8BvK+AfUEcuoIZFpR1ACmOt5H7rHDzGhvPOGblvRvjLhOXan1LMD6RVcS8K
	 06zOn+8KcCP8M66DYHXpzRL0dUupRP2wUqSItts3s7bJoHS5Rqg5+FlbRHjMnV4ys6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lvSACHwD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dKoB9Q0O;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDBD5606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 20:00:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDBD5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lvSACHwD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dKoB9Q0O
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9I8Hrv513344
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 20:00:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=xC8Q7Q3vk7l
	FwT4K19YwPIbsC5BOrj2BcbsYflf++cM=; b=lvSACHwD8ajp2JfFsPtXs/jGt7N
	gdNPFDbmTL5F1toEA7QFe2HesaNnPXi4cnfLt2Wu9rZZSqFeHYcB7eoZue+kQ7V6
	ZRuxjHExAaIyBwFLixQDmYptmjhvvDcJ5D4qxzcRNNYLw5O6qHfaGOlZbzwmRM2n
	Kkqnpaj8uAwJRG0xnoNmkUQo4pvs3BzWUoWFewMA6oQW0DTqEMdn003zBr2zMiGU
	C9fPKL0vgbVNoG99zVKDyt6BA6Fq6gqxfenPQ/uNqn4ow3U7QK+3D0kL8IG/h69n
	8nBGupBkT7k9iSO1NuKZpQsfiiFUmpWM8KNfx5x63MeeuYEZeAQcql5RSSQ==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfc0k0f4c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 20:00:17 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e2273d58baso1103291b3a.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 12:00:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796846417; x=1797451217; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xC8Q7Q3vk7lFwT4K19YwPIbsC5BOrj2BcbsYflf++cM=;
        b=dKoB9Q0OZ+wza+49+1G0yYHBCGD75nRhSG0XQuN+VKbJrUVzqO9MCvfheHo8o7uEoM
         p7PDqNtOaAjGfVSLEa7GCOoViRc+s1t4HTWGWG7UUSnBO+tcYSrtC1vODbkvhGWVSnrc
         OzQD6rZJiNkIm+zyqgxO13uPqV4ie53G6MVkTQksRckjogQzNZK+g1p25fHuzXp2KEb0
         R0SfXQBCd9xO9b972c0oZEqbjMJByO2EWPPp4NtzgcdfWxbdMR/BHE0A2KYIbdoKyijY
         UgljyeRlLG9t2Fsd40dIiqsRNaUNqDv5xPP1eipcb3sQhCqAAHIk5GFzr/bfn3nb2j61
         OJRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796846417; x=1797451217;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xC8Q7Q3vk7lFwT4K19YwPIbsC5BOrj2BcbsYflf++cM=;
        b=pFAapWvXnDSwBAzm02/0u1eeEtxrjWTGVyScA/6sCr0A2ZSVS1KA+cfv6QdFul5AeW
         dlAH835UVR2HW52A5KRKACCT6dYU4keQd2Y4tJNtYpEiQ2HSu2ZN3e6coaj+7CMpkOh6
         8ldVTIJqQtTHX465+efkA9ndZuFh6u40NsCuL9tPlXSJ2QN+ygacdZYKxzV+RtbyYTSH
         sXLjUctvDJsuAhvgEgSJow0a4deoDDrj+Skv4jDwtaiCUHDVI/xOnrah4VmuWYzDH4xC
         WFvrrVoGg83QwwNKtfNB/BBmCnEM1ez4RvWBMqeiy9/gvJdtxztXzvvT1K59kFfKoseu
         1/AA==
X-Gm-Message-State: AB4q+uEMQev6ifYgYpbJC4XxjfuJCIaHkrLrdvk3ngJ4Rqnp0SJgSoeM
	mLIlX9OEO8TzKbEA3sk/07hAjdsPYTQzdLtVb3IKDdOKHT02P6WjkWOmglGezV5lg6PFUF1HSKf
	Vwy6euX6Hmku/hP1t+rHg8oNlHUY4NJzpY7kne9c5/AxuHF/hgAYyLBzpuXT5C5h/+2Fr
X-Gm-Gg: AZFdTZc2xmaS1DxvQ+0eESP07hO86t0aDzRgoQkgHPt/9px45h5yK0054CbooMpFHB0
	z8scAo58Qx0hkunwAReLN5RGgt4QqPOAhjhUqRmy4hfC5N9B2TbRxlQ2zyHwGRnp4I6GkkFtv2n
	Q7JnbhQe0wRAssUWnNkqh8LdcEWCRUaBIGde9EVUtG/GSg99qeg1DVb7SBNW3ONh8wVVrNs71lv
	VRBE6mauJw1n5rHs/KmBQkrPRdgw08qri+PEWnO1W4HdEb5X2bjJ6shJeLkSg7klI/f/pY4FiAw
	D8xQsMmYIVoPIPELFJJPudR7Mvcj/rgSkXuQ3wVKqnRX7/yjua+zz3zNVfXVfKXfkfN9PU6YNud
	bMVDOntrO39umE0VJ+lq8U6ShRgumDuwyF7F5iR64yKr/Pj8GUy8BeoICm4Z5nLLKPDEmxFKGPB
	mdOFA/O4WlaGcHZDB8nHfBJE0/h0iw1NifvdYeSCJXNs8rU1j46/yS9GxO
X-Received: by 2002:a05:6a00:3316:b0:8e1:f4ea:1d7c with SMTP id d2e1a72fcca58-8e4fa14825bmr3708357b3a.42.1796846416552;
        Wed, 09 Dec 2026 12:00:16 -0800 (PST)
X-Received: by 2002:a05:6a00:3316:b0:8e1:f4ea:1d7c with SMTP id d2e1a72fcca58-8e4fa14825bmr3708323b3a.42.1796846415898;
        Wed, 09 Dec 2026 12:00:15 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc477381sm2355024b3a.41.2026.12.09.12.00.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:00:15 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Bartosz Golaszewski <brgl@kernel.org>
Subject: [PATCH v3 1/2] dt-bindings: firmware: qcom,scm: Document SCM on Seca SoC
Date: Thu, 10 Dec 2026 01:30:05 +0530
Message-ID: <b3b7c8b6a7200b85e2d321e125833631603eb454.1796846406.git.yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796846406.git.yadu.mg@oss.qualcomm.com>
References: <cover.1796846406.git.yadu.mg@oss.qualcomm.com>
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
X-Proofpoint-GUID: 2tc4nbsAM-ezZtO-bsNUlLyR-Rg_GpDY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3NSBTYWx0ZWRfXyjiEjqcSKx0M
 4a11kg7ZR6FZSKfWQhf64U29MtSVZprI8JF0/FJI7WfxzuOdQWAIF0kfVsp/USx44zrwveyqD90
 M2KXMcWnKUIkE6g1mGw29TEW99quevA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3NSBTYWx0ZWRfX2QafGUmpty3W
 amFBoPdkyjvHozTNs4kbNWTY6Ek6PG2Va8H36u3xSZNjWHvAO2GCtD1J9ooif1L7TWoWmybamRK
 D+sxDmHGezUVWL3LPIUkuWUJMKSdmhBDGWXmAYVLqojDgSv62cbfyOoW+bNFyxF7JP3YsuHZaAy
 JQRSWg7XaAKxNAqGsHMXlGAd2X2/Xg+hx2Jky4rSI4gAsPPvjADsKbI8TTBhGh4BSgfuN5dUAmO
 eNELNbHv0FwWx8Iax4RCrMyHIueD0r64iitfbahK09Y7/Fwor5na3GMp52jrFGThvOZsmZFQN4b
 xY0dn0bQybs/vEO/Y0y5UbXgcqLl3641ZCYWx66japGxgBtweTepLd4AGmImZqI9C5F8sNNDIk5
 PhSc4cpd7t2JyOTEkVKgqJJDCAZk0iYOY++nNHa1NYR78S0PJcMfswvBo16DngFpElVdOA2uNDl
 dT1ppqAd+z+23z8+i8g==
X-Proofpoint-ORIG-GUID: 2tc4nbsAM-ezZtO-bsNUlLyR-Rg_GpDY
X-Authority-Analysis: v=2.4 cv=LaOpeTfi c=1 sm=1 tr=0 ts=6b19b351 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=ODRdVJhh_vstC5G3r_sA:9 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090075

Add qcom,scm-seca compatible string for the secure channel manager
in Qualcomm Seca SoC.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/firmware/qcom,scm.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/firmware/qcom,scm.yaml b/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
index 40a267c54b00..c52ece62c9bb 100644
--- a/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
+++ b/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
@@ -70,6 +70,7 @@ properties:
           - qcom,scm-sdx55
           - qcom,scm-sdx65
           - qcom,scm-sdx75
+          - qcom,scm-seca
           - qcom,scm-shikra
           - qcom,scm-sm6115
           - qcom,scm-sm6125
-- 
2.43.0

