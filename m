Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413208;
	b=qFe4svkaJn1C94HkFQM947bLbotrKZw5ggTF+olhWbo9C3HEyqJePvGXosHPUfVzLltZ
	 M93ypJktZ6lhad2J888TSoniIOVpKTp+K//4u/owuR0l/4o/MalseC93tq+pa6nCkkSsO
	 YCMxrm1ERrXeXVcBOASD1Vkx2rIJutvcqSVO4j1WAwQOxoACecA2LpX5KhTvNhs82CwGs
	 2QucUTuJI/BV+ghw1nTDhYCrpiIyS1X/jXD4yJghY8c83xdfv14mkooRlbQT+Zstgfj0P
	 RcCYeINsHTxJ9EU0gsoHBn5xydyCAwGFJVFbMoVj6pEpol8eO1nz/J5BupQqcGj8zEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413208;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/Tv8pbgG4o3OuVr7Q1t7p5eQCN13tQ3iZi0q9rFrRaI=;
	b=zY1MAyDMhgxM/orMmOKl/ReZT8sesfboA5HFfvKVGzRRbiAFhnncDO4BvwokqPpeg9qI
	 I6/a4lRK8Adzn0JT8Mjml/i7KOfBWip4MSwzsFEOj/C23vnvCPDPVw1+5O5Bq/WHtgqT6
	 YVx7Qz7GVfQkbncpp//4g6jsg8v2f3G5BTsJdAJENjjT1eK68x0NDqBfQO7ZOxpGBqyD1
	 6JTpev+mIoRlJwehCaiyJ7Z88lYflUljuqPwEcu0ATgrr/6JwPBKSvK5IbO3yrb2hMLSs
	 jaMjUIEvfvwNRtqTA1B8dKjcw8SqrvJ2QYUQukwVIRv9U2e1uNoj5i9ume+dWkZ7jlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="R7/FLzLQ";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UbrSe+z3;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4E54606A320
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 09:26:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4E54606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R7/FLzLQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UbrSe+z3
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8a0UM2965186
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 09:26:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/Tv8pbgG4o3OuVr7Q1t7p5eQCN13tQ3iZi0q9rFrRaI=; b=R7/FLzLQaUtmoIKT
	KZ4pExX5j89hoyVo9tjoDvrWWVug/gWDvqnbW8AY3PH2kx75NZwMQbaqOnexnVdS
	rdRdMy1FIxSsJq+RN0AfudWzBO9e7SDkgWG8e99/dr5XiHS9fRNyXF/XSMw0z01Y
	rrh9SkKx2fQEJh8xJ3DjqZt+VA+RRiR7r5DecxGksbzFE/Bi0wfG+4v0n4K+f+/K
	gHgZoWspzWAk3dpdG8O1vSO/xZEk+PciK05EcbIbGiR7RRCk8wA2Fcn4tl0upNHk
	jWL4txLAyvERS3KkbjEIHtFFZfgwDSEtgiWEb1XbgWj1/iN2PhCDrOKHwRGreyxW
	I9r7MQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9a884r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 09:26:47 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-943fffbc5dbso26232785a.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 01:26:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797413206; x=1798018006; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/Tv8pbgG4o3OuVr7Q1t7p5eQCN13tQ3iZi0q9rFrRaI=;
        b=UbrSe+z38LztdPicax+BW7goatPFNkcM2uw011dyb9HktEbSZCCKv4V8YJZQyVafCK
         IjXoBLhMsoOJ33LsO2zKAhCoPqxyH4TBme+9XLNF47hXYt/EV1/P0Wk2tT00s4snDZRt
         LiD7R1UzyFr/ig+7mDqZxI7OgERlB9qQBK/mJD22UlBsPwQQO8csVw/vO2o9yUz85YPg
         whQYCXeDn7vROO5Lc1U89+kFA5DNcD6ZzeXkIdWFSfgltGZUthulCAMmVoxzZsGXAcoe
         oh0cTRYqjsqB0db1T70pajEfocgJ3kjtBmrvQ8c4a+4TRIXs38olO3eossODBZCpqAkq
         yS5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413206; x=1798018006;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/Tv8pbgG4o3OuVr7Q1t7p5eQCN13tQ3iZi0q9rFrRaI=;
        b=LO+y70vcbt81YoTwWKlQReslMgFwk9L6mKGhqVduQTVhDVoPW+nG5c8xzFWv4A/JE/
         HPWkhGSeRoKzvUv9P2sH5nbYFUT9zerRAQzhyzq0t/p1vUJqzMFcVZ/KJPMXdWZPzRVV
         hLl3FCLeKdW1woNPwNX5NjI9ENy/ia7fUY2zeH80N1wuxVPm916mtyuSeIeMeifmyU6m
         /KGOrRd0payOETMTiDV2vLcjNVYPiIQ+6ANQ1jZFTv67KuZ91iRVKLIhBsRSHnZ6G3S0
         8hbwXGhNemcguy345Rn9V8VtIawEmi4CofE77zBSDc6Lub5qojyLQzFxXOoKOQyUGKXD
         i5EA==
X-Gm-Message-State: AB4q+uEO5MduXhBZdkFarQuy7OQOzjGL3gydLpdC7nfOAs08gaODVtDN
	iQ+Ya1OcBvSymg/oVV4VQwCA93oYcZWvZM7gTnWYt0gJ9tTGm1/wwwVF1Pl5QLHRovRrP7KpDlh
	lTEJ9x9JckFUX0igHDLdluS6ORENNHn8sjvQo3dkpFx3XLzZ4LpjV+htXV8pxjpVLrVKy
X-Gm-Gg: AZFdTZdIQPuswEtV390Fa69bW2SSuJTFKWbiPIfTpq3DbRB0ZUYVTMDTdD+B5qbpXHj
	i6U6sWy+u7odN0Exvwp0wCnj7oHCQT63ppdqVYtHaVYH3Q4l5LXhCho/P9j2stKUpZCmaKOxEZ0
	RHAVn1Rr/Og/DZLilyN5PJdF1QeMEi0Sy2CIyPLcyGBNDXjj083Dm7HYoAlP1Fq6GrslI6edmi5
	fhth84XgAt1/zhdrGvmDKH36pO6YeauTMyLQaOpN8lhi6q/EIGesLmYSvN1yw4lKcxZuC0+6vOK
	t4xbR6vaSijQkQWvw923DPu5j3AgjFsQ6V1dDzhoQ3zpFRR8Vc+CUmtrCtu5gfhnvUNzC2nl4C/
	oheQBQbykjZTw5df2o5iKer6UcR/TtiWS1G5o8diJW93EXAW2x56xFdn9T44DWoD9NKkN8l4jsV
	eULsDYQw==
X-Received: by 2002:a05:622a:e45c:10b0:55c:b745:bcc5 with SMTP id d75a77b69052e-5603daa0536mr38275741cf.1.1797413206198;
        Wed, 16 Dec 2026 01:26:46 -0800 (PST)
X-Received: by 2002:a05:622a:e45c:10b0:55c:b745:bcc5 with SMTP id d75a77b69052e-5603daa0536mr38275281cf.1.1797413205562;
        Wed, 16 Dec 2026 01:26:45 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c9986661cbsm422905a12.5.2026.12.16.01.26.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:26:44 -0800 (PST)
Message-ID: <ebccbeef-078f-4d38-a6d9-f960879dc63f@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 10:26:41 +0100
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 12/18] ARM: dts: qcom: ipq8064-v2.0: use the documented
 tx-deamp-3_5db name
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org
References: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
 <20261216-msm8974-usb3-v3-12-22f424155c58@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-msm8974-usb3-v3-12-22f424155c58@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b225957 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=vH2SS62IRSTP94nrzucA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: gF9X1INqhXw88P_7Sq3AoXwgIJ_F58ZU
X-Proofpoint-GUID: gF9X1INqhXw88P_7Sq3AoXwgIJ_F58ZU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzNyBTYWx0ZWRfX4cl/A6QgaDnq
 QmOIOVf046lpxpVSnaZG8S/mqHCV4b8KZQH89oAh4N3z1eA2nXDS371wf1WJMG/fZxU+U4EJZgb
 TmdaYmgvcl879kgeYgsFZOFCaG1p4S8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzNyBTYWx0ZWRfXwYzBkK3uLSX8
 261l3OSXEl/4XaQmgQ0rThzJrebIezrKgkdP2HNfFEkyq3uLvxQsZ6j2zqGRoVUhE3WP9/J7oDU
 mMb2ttTKk5560QHcczOXlS9bNcYblcXrpssvrdcvjsYOzSBxlZC7Ksi8ihAbVAfLsX7yfh4OfNI
 1ZuDdiU7McSGvZoroRf2VaHwgQFOfq00m3K9GhL7z+3fQDmUZk2elNFpb0Av41IxbmM641ssKVg
 ITj3cLp1M97hqHYJCeNBHNEO/SpoSKk1WrZPVsCp6e8V/YiC7DgJaZZOiv5dfF+mxVocMJhMQiz
 KxnqE/XFgEGPXwEwVxP5GdoVegy5+mbLAJ9XIarEvkNNk0/xTglyBbZW9FrGO1Jlz5uvgRut5h6
 D1k5Dxa1WS8OQYPXh8WgKu46x9ZWEHgM9lgP1+nYO1mHe5ITtt9+VH3qMHg/X3FkPA3+RQ2CBKH
 gdlWjInDD0gatCr4cFg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160037

On 12/16/26 1:26 AM, Dmitry Baryshkov wrote:
> The SS PHY nodes set the transmit de-emphasis override using the
> undocumented qcom,tx-deamp_3_5db spelling, which the binding does not
> allow. The driver now parses the documented qcom,tx-deamp-3_5db name.
> 
> Switch to the documented property name.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
