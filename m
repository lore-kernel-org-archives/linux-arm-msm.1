Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797826910;
	b=OWEoRgrHTDqgDEpZfJmUzk75KwE3HPT40Qii9OKqKyZ1nfdYpivYhXc9IxKRFv4iB2Qi
	 E18CQkIiAxgz/9D0POWkGHvpxF6eMZ4ZmmrbmRaXH8qH908l6UhZSGHF4wQCPoPm0tJZ4
	 m2AFEmEI7Nkb4/bhXqCppeXTFbBMo/AaFvrwkeYyXNp+fN5sHPxYY2dZ39OAQWsG9DPy+
	 E+CcBUt+PeSIfXZyewkUUDQ4Co0Jdjx/dEpSKt1cVISmr2ExB8x50f/rDyrcF7ss9hb5X
	 6cYh8pFOXngidxrFFMHd3yw67LYz3z/dJV5HbYIIkNMubjXJW2UdGfz1rU1qRjQvDDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797826910;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jOBqatvgVJF5pQesN5mPcbccgjQZrBaQbTY9Ppvrg5w=;
	b=dPJCRZtPy6TWyUq1ilnDraRA4imnHNny+6beMcO0WlUetGUvob9HGXZV+hvSXHbx3vE8
	 sH44OcNhC+BCCVI9oQeFuO9vu2rHZe08FDkI9G0kwFBdfYtz+j/CqsUAnSCM09TbvvXmj
	 Hz0gq6BVwktQi5DSuuCNw2Ay5sPGO6zwFtXs4sM76GjFfDS25dZHWb0OdWeh1fmun05Vk
	 vOd4R6gndG+x4m43ZHO3Reso6o4Zef93zgMOt29E6XUApGyRC9BxuElTCGFs2D3C1PjxG
	 bRtJIE0qiiqRi3mFKSeKnk3JcfpkrAKrFy2UeRPjLcESiDBmT2i7aW1mptpMv6UR5gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SH3D3doP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VLrIpk3s;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2B4A606A33A
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 04:21:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2B4A606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SH3D3doP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VLrIpk3s
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL0vCPc2655444
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 04:21:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=jOBqatvgVJF
	5pQesN5mPcbccgjQZrBaQbTY9Ppvrg5w=; b=SH3D3doPfXngUviS4Aj3lmqpmEQ
	+PownxnNUnjzyofKj8GBpqG939V3v2DRXfNB92qK74jbAqcaueswBF6+10o86yJA
	qhGtWpezH5muXBvj5ru/L04DEOeFMC0IwOPgHgPn7idZumWbtD13B8AIKBrE0srT
	CebZjxP1Qd+fly5WbeBOwbWcdbGEnqpykwcrcu+7+9PdpVnMWiMoZy31U96IIYaW
	5WwvHO+rO04WDp90oFRQ6UxD1r7xqUOq/LlYRjb8p0xVxOMfFJ6k6ZTP4VPw8i/3
	uJEk8+EJUl3qVa57fewnMQdmQPKIEivJRnbo5hbKeIWIeFoCk8M2p1TT0fA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnhgymnh0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 04:21:48 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38ab915dc72so1031887eec.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 20:21:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797826907; x=1798431707; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jOBqatvgVJF5pQesN5mPcbccgjQZrBaQbTY9Ppvrg5w=;
        b=VLrIpk3s2qU4LqCl7x3sRveRhcZWRaNAwomLcy6LSaB4v1It0ODdGFiMqeWSToD3nQ
         tAiJ1vDcqBAPh9JSQqHASSF6nHxzLg8csgmZx9Z+n6gnHFkpWYBdjOEpj9sDfQ7lR6In
         I6udK2iAdAb4pcZhGth+WsvDeALUtAFQ7WxfhBJRiYWsGIe++vlqU5AHEtpDHmdb6m85
         Ka2AOaOIS9GRazMI+y4iJskT6Xjac+ee7uQJbpFKxqlcKmw01hEmzejOQvfjDr0o2zWM
         BJBuJgkGpZ7IoqM8AxhXPvLD6cbCTnyy12+6P/hiHkj6SR5UMhiHvaXEkUyA0LDusH+m
         gfcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797826907; x=1798431707;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jOBqatvgVJF5pQesN5mPcbccgjQZrBaQbTY9Ppvrg5w=;
        b=qeqyaoup0wcsOZ+xW8m2DcZy6Por3Pm1FfVCqQy0e+y+CEeQfTIyRHjDmo5iftVDRW
         cvdQzlKsBmQE6ll/2rmwvZPNDrYJmjv25FrnuBvLiVlSc/sRkZfu5ANv9hdyXIYDX+s7
         y7nMef8VKatwYCnZWl8Jvu7ez8wxAJ7/vvnE0hONC2GH/d/o0fiUwx2GZYy04JMcygGF
         Ddd8XMXisKIW28shGvkT+zt0iixSlg8+6No6tOmmJ6cSoz6TShfD5J9i9mcb3BHWprog
         ddf5C3PCsa03iRsJUDRnZt1GAQYmwe1kTCXUK5MaIXo4rGEdLH/GEkYjqulKnFndltz1
         zKFw==
X-Forwarded-Encrypted: i=1; AL+hErH5xwR5mpckieDcWFu3E748ZVlW71AlHmYxA/XbODpTupjBzPLUrRPiDd4UC4tUpauzdhAsWAGlwMbWllYk@vger.kernel.org
X-Gm-Message-State: AB4q+uGVS1lfr8a25GjhVo9brkiINJXmKrtJLIJefosA9sB33q48EI1E
	vpENonbtxkbvhoE/1CQET6zrSRW3PODmt9/iJxhCFWz+gVQzto+/mM3WCDS+KWcCvKWJgsIyo5O
	IhBONJvCu7tDXU0Z8DAEBuBytn4QFZGO1pMMDXan7kZXZKlqLkg6a2Om5aGHQs445kTUx
X-Gm-Gg: AZFdTZfIWQ6XjkJHwXs0GehqE6GCwic0I9yRj4naqxlJsx/8saKNuQLish9FCzLaUxZ
	aK1gjcV8mywgEQgmJEGfVQzQkeDC7U0B0UmgV6mIh4T7Zc8fPs9uHkMwJVO66bVieuQ5lFnipK9
	gFbmFGK+V8rUtk1nDmXAWSm946Y3fr9wKBg94+Q1WhNA66wK5C5fN0bjewqm22Sl1+A6VAhofT5
	5zjiizf/Ioxpk4SXmNxqxC4hjXx+Xxf5x4GXdePcbr6KlR8rWKNNBkat0C6rmTyxPAAsJhmy5g+
	FVv+fn2DBQckr5q+bqcRcUE8TsfSQMPsSqyXAnjMViMVQt7POupJ6JHpLee4LpST0mpw3WIV6MU
	+XTH7KbTR3lRIWpNUrS0o3OHNn+547w7BOaUquFYWBmK35TL0VdTltrEqCAYQ7Dk6cQZHApY111
	4LRwRej3hyI49eicmcwQJoH+8RAxCSd9RKIyMeTdgGyy8=
X-Received: by 2002:a05:7300:50d:b0:38a:9316:a3c0 with SMTP id 5a478bee46e88-38a9a38f3c2mr9188874eec.20.1797826907569;
        Sun, 20 Dec 2026 20:21:47 -0800 (PST)
X-Received: by 2002:a05:7300:50d:b0:38a:9316:a3c0 with SMTP id 5a478bee46e88-38a9a38f3c2mr9188852eec.20.1797826907110;
        Sun, 20 Dec 2026 20:21:47 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm21753449eec.13.2026.12.20.20.21.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 20:21:46 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH RFC v2 2/3] arm64: dts: qcom: nord-rrd: Enable ADSP1/2 remoteproc
Date: Mon, 21 Dec 2026 12:21:21 +0800
Message-ID: <20261221042122.589741-3-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221042122.589741-1-shengchao.guo@oss.qualcomm.com>
References: <20261221042122.589741-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxMiBTYWx0ZWRfX3/EhE8np5jAd
 Rfu9jmvijyUmv/6xYxbemtdFBH6l69zvv3NKqJBjYyf28zj1ormURrSI53Os7APodIhkE0N3B5M
 DW6BCI5xxHN/23nxgOVs3Jm6Hq/PflA=
X-Proofpoint-GUID: VVZV0t3scMeIfKyj7Mm5VZtvIQxD3RFV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxMiBTYWx0ZWRfX74HHGNy2HWL0
 HA08cZdTRXOKs06I/X4Gypto6/m+/iJH8wj6JKSjmegqCUA9D/uvjyUH7CFMfeSGNLkpT8iH9q7
 K0YM26P6excXogvTaLv3hhHXVDxKjIJSC8pIGB2rUXqwyFoxvdoEOlMi4SpWWNncZneeIvLOi2A
 qEQ5lsuCIq+AwWtySvBBqXPQ1yQg2RgE5ypz4kUUPmg2FX6ZjR1CzNCNJ8IIgM66RFLKnGXdXWd
 uRXef8J628n++phaT+WJbs+9Q8pogXPbZH9xfI1tSojmz8qHO73GDbamVjF4Uqi/VEshTyxDZ/S
 eknc/kg88XKTV1sMn19hdlR5n+opiYLwYq8jsvj/bK1TAQGdC4wLiANY6jxC9BTcqOiSGBqwYIz
 2xIsylqNxriPYRoZTo41MXEiy/DYXqmVMzbbMECfl/1xkcYB05UTu9mIXAUhuNZjK7YAtysTFzY
 /kXItaT/zun2PkY0adg==
X-Authority-Analysis: v=2.4 cv=RYAFmFtv c=1 sm=1 tr=0 ts=6b28a95c cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=szzLRETWmFZf7GmZ5yAA:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: VVZV0t3scMeIfKyj7Mm5VZtvIQxD3RFV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 suspectscore=0 malwarescore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210012

Enable ADSP1 and ADSP2 remoteproc on the Nord RRD board.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord-rrd.dts | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-rrd.dts b/arch/arm64/boot/dts/qcom/nord-rrd.dts
index 8606e8d17647..0edc7adae13e 100644
--- a/arch/arm64/boot/dts/qcom/nord-rrd.dts
+++ b/arch/arm64/boot/dts/qcom/nord-rrd.dts
@@ -802,6 +802,20 @@ &remoteproc_adsp {
 	status = "okay";
 };
 
+&remoteproc_adsp1 {
+	firmware-name = "qcom/nord/adsp1.mbn",
+			"qcom/nord/adsp1_dtb.mbn";
+
+	status = "okay";
+};
+
+&remoteproc_adsp2 {
+	firmware-name = "qcom/nord/adsp2.mbn",
+			"qcom/nord/adsp2_dtb.mbn";
+
+	status = "okay";
+};
+
 &remoteproc_cdsp0 {
 	firmware-name = "qcom/nord/cdsp.mbn",
 			"qcom/nord/cdsp_dtb.mbn";
-- 
2.43.0

