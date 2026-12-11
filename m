Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002900;
	b=Ggtuk+M3iO9CYkyQA8Y1mzckGfFqiQRiiGeFDm1fdlB2CydyiIjre8i66TcFFb3vkmb0
	 b/oltf7bBCtasBayhqV/0H55PRkcx4AAs/9j+GIEJXEqIOMVe+aXMc5YvgDBPYd9JJ3Gb
	 v5eUm+gKSpbJYVD6w0t6YL8vxAYsphPCa8xFJ6hN2MLa+3m2wZ0vDEVmTc2ydEyhhW+LS
	 22FgYrvIZHqYr2/ofFXYXSMIJ1WGbgeyomDIMVo8lLDNwgLBinRD08ihIVdjea7spdppo
	 NqttqXsENBsLxZXzEaY5yDH5SVRiCb27FQaJbglAN3mQSSTYxPgZZGltVHqvPVGw9FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002900;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HaOzPLMEqYHvTZobDI7OoVCm5jdgzqMLK+mRTD+JygY=;
	b=3cvObjw8bsfAUjt8xunCVtYhYgktbKCbSZF8SgO1nCmDJ/rBumcny19cHILREAKg8x6C
	 1Re81Ix89x6fis08Il2/MHWwvBBpL8OqXyE3r2oywV2qoXdvluwwuyqJFZWjzY2gJBM6X
	 ok8SloJsryZG1QrQsNPCvQCZH4W3ZagZY9eMavxG3H6Tx3p25zMW4vVGpBZJ/Ai2O4fUS
	 K5abpsJpQNi33lUC4iyk7zPFUwnK+o/lgS75/VVZNlcbgt5oqpFbMTe8dtyzCB5HZshNa
	 MtkJuYvaMPcBNl6CxwnuRilYcgRlaDQ1yl3vOZLoCbqkYSSiOdK/Vwl/64+Gw3UpeAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cIp74VGS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c8EFoeEy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73612606A32E
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 15:28:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73612606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cIp74VGS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c8EFoeEy
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEwFt51724425
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 15:28:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=HaOzPLMEqYH
	vTZobDI7OoVCm5jdgzqMLK+mRTD+JygY=; b=cIp74VGS/PNFdvXgqaX/7o5kHaF
	kaok1rV0hqE39W9Yt3BmelB6NT9lqm19xAtOuVBEl9t8xS2gNjkRxPZMWC6Qthud
	V/Hc3/aIDoJwJBY94IQGCHBsX11PZd2FWnxj4SIogcOHBiK1mjFcsXOPOS6TIg1B
	/4lv6uNXEk2/xvFLvbWNUWRXfQ+5jxWywDkhJEi6GcJVDF6gqLqCMkvc9GDWbi4Y
	7+9CRV0VJHYVgVDV9Gt9u0DmjyjlRC61NoYu8AJLa2f9W5AoR0Y1zVsbqjsfJhb8
	ZTtxvvJV0EnDaTUNlMd/IajeHsyS+lsm8GC0sUrbqCX8UjYabREVgWphNNw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bpb018-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 15:28:19 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0ac2d8225so2526855ad.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 07:28:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797002898; x=1797607698; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HaOzPLMEqYHvTZobDI7OoVCm5jdgzqMLK+mRTD+JygY=;
        b=c8EFoeEyg5SrWb/oY+PHsLmUS3Ymg6CihmXhAgyZYwerhrbtDFTQAFCUgt9w3s7SQr
         wBrc1Mpvq9VgT2CDpbsfrVaWPHrxxzMjRRnfog4E44qeS5C0Hey6dnEBJmdYBb05H6Y4
         WikpSVEAIkBtTEh8sfmHcsmL46ty1HCMeyY2HeaeTsGVed7+LZQdhUs7n3uoC+Upkdns
         Qn9f2P1eQaF5/o78dESmnTNCDGOJmmntfAE6k/Z6aflRAkwLPix1rc7KLXT78MIy6H+G
         3idLIigb+v8EuFzDA9tt6MqqWSOYfROCEe51yKBDwb1ATlHChVarbu3nJz/Ws2e37YLe
         ZUrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002898; x=1797607698;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HaOzPLMEqYHvTZobDI7OoVCm5jdgzqMLK+mRTD+JygY=;
        b=wQ5SV+gr8rZQQ1bed8q3/p0O31Oy9JJ/IYTbwOBW8MkMMXYCclL0xMzaqplH2yJw1X
         gs96GT705BvTKydBj8kXqLGIuJiDu6fgokb6+bmaRxH24stfRpV6FCZdRsKExpuI5sBK
         3S3FUM+C9ZLu6n2wmdtPabtNGES2DvhclHpFlvRDqeKu4tWCJcR353Q5RlphXBtFD4Q0
         DhAbQXVMqGGQgB9Z7RNoHB03Ja99w7gkg5HGFs2brIyrLBMxCSOh9qpp52gyD9klMxvG
         rKjLTxx/f8Si16lzkhTxrw+mNK4Kq2l13phULwXKQFrDxFm/FYi5DiTz2C0k9kDkEnNL
         FKaQ==
X-Gm-Message-State: AB4q+uFMKsZr7YUAs6m67NZX+dh+3wjM3JbazI7NDVHBzFzGNjHjjI5F
	d7mrm1AawVz5zSXS+UFc94C9+njZPWHjCXiy4ZI+PmbDeJKUmIGRMYTt5swg9cgqvjtfLCJK6W2
	QB1d0r+qWQ3izIhsCeZkbGVStnET0Ke34ozeLCiVCAyZsoE2q38iG0Dtj25U979jmdpZZC2Ws13
	NN
X-Gm-Gg: AZFdTZeLJtqDTd0lUjPc+IQZH4S1q6bJfZPzOklV84DG6MH8h8ZgfTVe/aE92oC/b0X
	4tXRz3ZRqiUoruTSSvq8DcktydTptTcgF9PZBOR/wj4jruuBOabyWgfmC2MglstrlvucyneHtYw
	YMk+NhKg19z5qvor6une/uvef9uuYtn4J/WublKRKmjgaY9QxRtrFencdc4rIwRAttRihzhiunc
	wwLuCG2Snmby91JTslBlqC6mSk1ri6U0wqRRWSbEcbyQjtJgqRL/1cRjBWQTFhRAtF3w4ExR9zK
	QwMc/cyZNJoTOXS4UtFexEe89yoGMa1TtulZ41VqqXSAX3HLTHxF+0LJF+DT88TPjdSM329SV7S
	8MSChMpAWNHYEwRZUaZhW+Yl1ifE+C7b1Dyku5zaYQ+n7Xt5ROHSBiTNM7g9B3fDVibjk/ntlVM
	BayLgur67XlShvc/ewXiLF4/Z+Y13ODxMKOyRrVBhigRKeCUOueeQV1e0=
X-Received: by 2002:a17:902:f790:b0:2ed:1df2:8b35 with SMTP id d9443c01a7336-2f47ba00939mr29005135ad.37.1797002898359;
        Fri, 11 Dec 2026 07:28:18 -0800 (PST)
X-Received: by 2002:a17:902:f790:b0:2ed:1df2:8b35 with SMTP id d9443c01a7336-2f47ba00939mr29004945ad.37.1797002897923;
        Fri, 11 Dec 2026 07:28:17 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d8d0ea4sm21326005ad.1.2026.12.11.07.28.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:28:17 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        devicetree@vger.kernel.org, Bartosz Golaszewski <brgl@kernel.org>
Subject: Re: [PATCH] dt-bindings: crypto: qcom,prng: Document Seca TRNG
Date: Fri, 11 Dec 2026 20:58:12 +0530
Message-ID: <20261211152812.1302297-1-yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <b13bc8fa6aac6e9164ce9ad0ab202d0df491331f.1795517666.git.yadu.mg@oss.qualcomm.com>
References: <b13bc8fa6aac6e9164ce9ad0ab202d0df491331f.1795517666.git.yadu.mg@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfX89bre2/oZwzP
 /Jy9I/Dly4Efg/OvYScb+VmBVC2i9z2wujisQotGuznJ+jWDyzwKNb6JaoaJ1wp7CHjoYwiSWxf
 cvr97teE5U8l0WaAgL943nea3XOG4ZM=
X-Proofpoint-GUID: W3kj19hsK651bb1IwYip1jRjuVrwQmYD
X-Proofpoint-ORIG-GUID: W3kj19hsK651bb1IwYip1jRjuVrwQmYD
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1c1693 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=XaBKu9dhVShpGIRw0_YA:9 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfX+Od9whZZXS66
 f26nsXbcvrC+OZH9NXDx+UnoPjK8VARBYyGqEVzpni7go6ZmCtNu7CAo7gWbesSqcBVGFoAJqaM
 2CN4PIo8BqjvmOdLzbvW2ro2GR04gtbxoMWKSyNp35imVfzLAIsX/ZgqOWKXxgf5vTuWcHDACbR
 hB5vCG8QoDXaZHGAIKdaUWxdMNO4GZqYSg1mXxn2IZEPDkwDFy03aLUh+oyct8RSsPMky38KitN
 xOlJ3tLVcFpPCvUQGYSLLgR30oc6vrQ3Vs7yQXLFjnNBXuJGnPToiQLHzWScitdn/shVldyReLh
 sRUb3MLGP4zWOfq1VQnMq+iaqJrK1hqTfSXhHlMscZ0VaLFcBjokKyiHkcKe7yf1ksv85piAyWF
 O2Qzw5Xk7nUm8/r75zH8wWkk0FFg/R4Rd7mF1vRIMYHUrTRoSfi5S7VQ7o4icOGIzcDHfvCpwK2
 5mCr8kXrUOIfHdSv9og==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110061

Superseded by v2, please drop this one:
https://lore.kernel.org/r/07d2545b5bb6bc292ea394e1683ab3c5b757fe94.1796214626.git.yadu.mg@oss.qualcomm.com

Yadu
