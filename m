Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516921;
	b=NRo6VE8BUbWL6HGCt7BoFxieDZzbCyZdMZfoAgHhAL4n3O70ylmfMP2YzwUPuVjvhbLb
	 EhMqNvciBOm03Tk57MI2EOyiw8NtZ9HkeAhpqaN5PFkoZhzdGOwxeFa8/FbppoxYPuPoA
	 xFroTJy6X8hs/kJVIa0aBKVFaq+15GMMYdoQm5yG0GMWxMC2Rj8ZNYsqiGmXRpkPxBhuB
	 IBCrfFLe98Ol9EDqMANesP8tl5uWkJL+SuXoJ5fG2/a/L6uHO49UjwqWnvOKkFHotZ3Jx
	 5/yrjZAG3G9ydo6ezBxx5DI8HD23AOngeg5m1oxKUEBIGSQioY+ausA5nS5kSUl0gqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516921;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AS/ERbe/gPVHQ7ueFxZ9iMa8sPlQuaVmUlVeturbphU=;
	b=W7znA+lOrYRuK8640mRbMUXuSJvIfwvvNGKGgx5gHRT0xxk8BagMsQ4N3WDa6byZ1Wo8
	 dVrJdGPpJrEoLKrF9yECj91+MMowdKh+y3fiF2H61TIXqFFBlolA1J0ImOOux0wZR55YX
	 DxMLvnhZdftPJmdx1Gk9FthOIDP69hEN1yvjcHjZlkDx6AV+6fwbxHTWAFcfiZtUtZMgB
	 03e9wOQn3X/UuoRaqk5cMGnA9UxDedZV7ixxmxg0u31Dpfdbhzmg1JDCWE8DzxK9IWlxY
	 WZrIKvukH1Ip6p+MsupkoACTN/mRwfTB/CIee5DSDsUCrPkjKNzA5OPlmOJ3J+xMVbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Y9WKIw/+";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZImFEuto;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9233606A334
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 14:15:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9233606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y9WKIw/+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZImFEuto
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQbLK110315
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 14:15:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=AS/ERbe/gPVHQ7ueFxZ9iMa8
	sPlQuaVmUlVeturbphU=; b=Y9WKIw/+f2abEuziMsIjCWzBdsiLbuO42phquK/4
	QPmicmdeBJwiBcvT/QyhX0VxNpfFDRe+RQy3Bl0z8ptpJxtRjlazcf5zqJG82yCm
	YUn5WeqlrcZcGT3eF8513g4BveS5NeWflPEKvhcxwBhAMhFId6MxgiDIHkg3nj0g
	TPPQ7rX/MnbGrGuQlD55xoTl1LTRV/aBvGiPcCCg/wqA75bw/Dqr1PlZ+5IZCNHX
	2OHpwlWWouSlDqIxKHAPB8lI8dpMxy7Nd2kdPdJWY+tRjyyCZe9qjrfkpSePnwmK
	qCLisQouQnWK9bxVOgqmBnAuB7LED5DEl3CU9yjTxBoZww==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jme8s0ry7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 14:15:19 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7cc3a482af7so468694137.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 06:15:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797516919; x=1798121719; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AS/ERbe/gPVHQ7ueFxZ9iMa8sPlQuaVmUlVeturbphU=;
        b=ZImFEutoWxn5MzQCojxpxaTKTDeu3drIDut8fUwe/0di6q4KaAAOGbug6zSYeMAZjr
         6l4eWHKambDLY/r+fS+TdB3WQHia+7H1wTn+lGssFOJr2Zjpcwd4X8V6quPMdaHrdCgD
         6BeargIHFpNh7iuKq9GvmLckhev26bjBy40dsbkyoMhgT7wgk5ZB0DLtWHgEfChektXl
         MJueWD9j8CkUOktkJeh0KgK99NtZowOoUPE2Afju5MhTUPd359W1yiG2ZzzgzH0mApa/
         9/e7IaHVtzuSMNGny9RWmt4jUt/Hr+PgLQyR84ngKsIt6fu0/H4XEyk0bLqMZdYQJYaB
         Mntg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797516919; x=1798121719;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AS/ERbe/gPVHQ7ueFxZ9iMa8sPlQuaVmUlVeturbphU=;
        b=SUSKAqSbl7PV54U4a9j0DWAcvTLm+FG55QIdmqJIUnG6HObyTLmj57QxZJ9dtsW/fQ
         WhlDNZlxgngC9cxOdY0PgovpopeT4XxCDMqkU5qLvtCIYon1xv/bgqJHoFZzWqZ0eunh
         c8ozwE5v8ZxMtpAaQ070HSwR6YLaDQjmRv/6q5VdnJ1t3E02xM6zsLKsyjGLc7vLf5Bq
         z8PgIxISU2LeI0d0fp1H5IcdJXWgtJIFW2b8ysZ3PKMcMgcdyiznJD1aPQEG9ZjLVSeO
         rKcgs5nmyav9m5A6XVsCzW4b/mUfqtTKZBH/qT2Zn54d9j6mduDDRiy/hosznJh1sVY+
         +bPg==
X-Forwarded-Encrypted: i=1; AL+hErFwvlJoHE4aUg3Yc3wWaJzPerTbpg46aAtlRQ6tj6cK8YKxVfb/x35KuQmU9KGe1jnRoeQ4XBCpoGHDRuQI@vger.kernel.org
X-Gm-Message-State: AB4q+uE7g2CLP6TyzRbbQLh9eKKssLR1QZpSmoV9ygD9c48zc1fIRqEW
	ZZ37Yyo0KsavdWgkTiQenNWe89zWbyxRDrgwKfikrjuRU57+ue+VHCvBSBfCGHyWNpxNvKuXRh1
	8IMTdlEZLmoSUhPRwMHearp/4VMjVhzObYcPM26NpxQErut2DHOr8aelBTWvCfZBAdBeA
X-Gm-Gg: AZFdTZfJFLnrK6KkK460NeFwhvDgah17BUdabctZuizwcGaMMg97Mu2aUaIrFUEv/1P
	RvLxqoXCJux/gJ2sbtDIKQ8ozSIxlxqbOvhP7t71L07cWR5imHMm/RKOuD7Heft3+yoCyxV8mKT
	Fqh9sxrZJojLIVLU7kHwva85V6gSvcE3yqDyrb+hqz6CB/EcfnAKohuVRSWWYnW+aRUYFywtJv2
	SAdJkKqweXcvDB1d87TVIg1elTDHn79kmsH3eg3XU76/JmJUlYtGkOZ7vrWFNGh41yzQvt3Vv1o
	9T1295SxQTLUyx7Ez9/AF/CLjQ1kl7Nr9au+kc4PbKEK/uNPrEfWJhFYnzmMZcL8GSaN6TWADY3
	3vmZLgPK59ajkQX3BTVtw7J/FwDCrOox80kwb1echDGsmjFLxGxA7KLhfAOGAcShh874U78BMvZ
	9E
X-Received: by 2002:a05:6102:512c:b0:7cc:2086:34c9 with SMTP id ada2fe7eead31-7dd6becee52mr800130137.2.1797516918958;
        Thu, 17 Dec 2026 06:15:18 -0800 (PST)
X-Received: by 2002:a05:6102:512c:b0:7cc:2086:34c9 with SMTP id ada2fe7eead31-7dd6becee52mr800061137.2.1797516918343;
        Thu, 17 Dec 2026 06:15:18 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b546fsm252101135e9.12.2026.12.17.06.15.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:15:17 -0800 (PST)
Date: Thu, 17 Dec 2026 16:15:16 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Todor Tomov <todor.too@gmail.com>, Jacopo Mondi <jacopo@jmondi.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mauro Carvalho Chehab <mchehab+samsung@kernel.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
Subject: Re: [PATCH 3/3] arm64: dts: qcom:
 sdm845-db845c-navigation-mezzanine: add the OV7251 camera
Message-ID: <x3rau5zp4prdvc6ufnivz33z2ssvqlk6rjhln4ctutjt2cerx7@3v4qvn4zrj33>
References: <20261215-ov7251-fixes-v1-0-b7811cf701f2@oss.qualcomm.com>
 <20261215-ov7251-fixes-v1-3-b7811cf701f2@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215-ov7251-fixes-v1-3-b7811cf701f2@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: ZDIcovUhwhNxXr1_P7kVsdROKYnblybE
X-Authority-Analysis: v=2.4 cv=abf0Dhot c=1 sm=1 tr=0 ts=6b23ee77 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=chkT-VEGrY4_2G-LCu4A:9 a=CjuIK1q_8ugA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-GUID: ZDIcovUhwhNxXr1_P7kVsdROKYnblybE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NiBTYWx0ZWRfXztCNiLtol0au
 ZQq+z05QNfZ1ZCMxMCNbn+1Hba1qyvoXtkjyiRHSVTcEajH2I5HhYrLYOnmw4R+QoJHYPS5HKMR
 EQCWT81DNt+X1rxk+MW51YKVPjurn2u5gUC7u8JhcTqV5vjFnhtq+0CNRf5BBt/YXdnnOnW7yXT
 7WoyzC4HG7Zw+LPoCVFV5Eg5gZdBo5OZDFLR8xSQbESBNEbLhhKC5/1jBM+GPynusq/79fmhaOG
 46CtSORWilArnaXgCyRZMyJxLmJDkjh0EiwA1/MVm6fhVfTUD7mGQgcJnE/6qxn/iTEeOCrV714
 cOfJQojAQiqp6htYTSEmJfTeXu/mPTQzE2UYRTX9eO5/tIczKI7VH/3TvseWozOfY/fNUA8kz1w
 fOQ0JeQ0HAWDgUnWHcPkLVE1aUGBvGJuSrIidAZnT1movJDpH/dstYCCRkeVCq3zvKR2IHLK/Ox
 WLD9WFEskm9PGo0QMHA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NiBTYWx0ZWRfX2Km5/BXopcZ+
 e3t55UKzDv22rm9spG0v8kujfIPMstPceJQ8WdQOX5xtE7SEa0/9DC1MfNT3gKyIL5ZO+Ci7I1b
 P48+id7++/fV8H+DXTsk6/3UWpdakfs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 phishscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170056

On 26-12-15 16:01:19, Dmitry Baryshkov wrote:
> The navigation mezzanine on Qualcomm RB3 has an OV7251 tracking camera,
> connected to CCI I2C bus 1 and to CSIPHY3 with a single data lane.
> Commit 80b47f14d543 ("arm64: dts: qcom:
> sdm845-db845c-navigation-mezzanine: remove disabled ov7251 camera") has
> dropped the description for the camera because it wasn't complete (it
> lacked CSIPHY connection).
> 
> Describe the camera and its link to CSIPHY3.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

With Konrad's comment addressed, this looks good to me, so:

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
