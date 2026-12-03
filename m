Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305380;
	b=yg36LOP4NiFsT7Fcdf4631AudS5xlaZD+Vld/hVVJnd6DSwDxoZ3gr1zT1N4YlEiFis6
	 8RY5Xgr10qYSlSX3A4KQJhYiOpVSE305lVNDQ+1tpTyPQOYr+R/ktaoxapOxlx+92Ymrr
	 Z1aWACfmuQEgvsXQ6fH2u3N/1Hnbgc/CO+sRQEYaa5tImgfsxTqQZIMIBEAPlRykML6Ca
	 KE0RrGa8fSxD9SlAaUNQRJyFgMRa8HAx4fc4HNmgrKt8PZGQzlLHDij6rUz4DZ72hrVIA
	 Di6NF4ngQk50D1bCOF7RoL75C/nkHEZJB9vVGnk+Tk3QrIc+iGfuf5QaxGdDo0nfTlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305380;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+SpzgnLroyvM5948aqKxAlpsc7XmubmEAh66fT/JG6M=;
	b=rsHe+iW2B36ldO6fxZmbaHFmvNJEEDvP7nou0nCTZzpj3Gpm+76sURyr3Ac1Owe7T8pO
	 3+IUiZbISq5krSSxYL+rzvPzsw7p/QeSwopPgDuJtXi7CQXVNsrFJ3veLIb1rVhjny301
	 IwfMxhVTWWouZt0A8i+VPbvB1t++KUh5yfRTKpW3iUm0nXr5NatDqRfOU/+EAFb+uzVJl
	 gfnyU86lPdZsOhlgaH8XiUcALxZ7K1jawb0jRlBkQorczHS7pwNBxaUOZ1ydDuNihJPZ9
	 udt+xeJbUqgqXnDEtoDKLvI7hxemV/4I8E7Ff4N5A6oGowCGAmGGA29dV/bmU2GUKhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TqzAghfv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ITGSIQ79;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7427B606A33F
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 13:43:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7427B606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TqzAghfv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ITGSIQ79
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DGYVD3485621
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 13:42:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+SpzgnLroyvM5948aqKxAlpsc7XmubmEAh66fT/JG6M=; b=TqzAghfvNjJOVADr
	/CECP7ReiIetzhN18Mwa0Gtf2OBH8oMFHQTqvmEIsQu8cP6VaqCCD8Q8Ws0x4YUv
	QbXersA0yMMSD5YFgSRlSRxb5VMC8l/UofpwxOHe6kA8RojYQQhbmKlXs0qvX0eb
	WHaxS+1R7YRO4nEi4wyUgBeWbIBDPMrgqlqlS2qx3cwbeq2axbwHM9AmKIhTAtAe
	JglIXEM2mHdhrKSDKMKo/h54oWDbtPpfLzwrG3QNCxmdBxD4yakDhGpKfmVUATaN
	36pE8dY0a1dFChI6I3mczORyshCWTIDTFg5+xEijC4//ThN9acNbYib0b0j5jEiQ
	rUruKA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3g41qbm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 13:42:59 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93edac5877bso224042085a.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 05:42:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796305379; x=1796910179; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+SpzgnLroyvM5948aqKxAlpsc7XmubmEAh66fT/JG6M=;
        b=ITGSIQ79bbFJJngSyQHbsbmrT3KcVvAPXelzMSbbqTzRz5jILDSiX3BZftYj79cA2n
         fkpK4uy1a4gQCZABGoMcnGDxxyoerPCLWZqyw6xD76IMNh5A3t0QYhz7NSe98uBOVO5+
         B/B4I97SlbfO18nFlMuyVjN9rAYWeDcyBQDEdC9SonnEy3c44v5Q+0BvhYw/Kzs2+JUh
         r4c0P36g684o+E+SvQr8bpucDY1BAUrxINddFKi+MoVtxHwavi6OTDHSk6jdm/1AAwcf
         Y9sSARZAHDhw/l9UKAWXoykr0r2PqW03RShyT9wlO0a0PlyllMdjqf3RRgCjxtkyas3X
         mGxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796305379; x=1796910179;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+SpzgnLroyvM5948aqKxAlpsc7XmubmEAh66fT/JG6M=;
        b=ZLaKNpxZ+8ilcF6pJWxNK5YfZNpC/XlyZc2BKDaw82XxDbIINjqYfdwsWmt4/t4lQh
         wbmAia9WwTYc+F6u2tvlWI9GhyC5OC9/k1I1Du/oUCd4Rthyh0KWCcCuI1e4GOibNNfc
         WNFi9UGNKez6wJGJMgtJ3Yxqc11+7lt5CTYQx1uY9amKNpCTvG3nvNQXRUu7lUkIfwfO
         5D0E9YqUQAma1qMOn+S5yYOeLbxgKRQcj71bUkt/DvaRqqp2icVTLTi2B81aNhXBG8I0
         s+afUAeRyqklcbjrASohi9FFfcGfAMqagsrROsbPZPFSMKYqfm5mXmb4fXIzuwmgvSus
         6kYA==
X-Gm-Message-State: APuU4Z9KRElUFFd7+xQPj8gO7JzxD6RVAZ4ggqTE/4ToCViQ8pvB6AWv
	s6QRcTZmAB4n3ixuuAks70/+VWZMnVH9dMwPvj9AgmFWPnHHZWA7Jqg+zesH+Nmyzo8KZtnMTbB
	oyPcv/A1xXtd5+bcpyO0HPmMj2JAZQ2hnKazIurvYFpUzg7YZuU2rPvyWw6BiexKKy5Zgg3saml
	Av
X-Gm-Gg: AZFdTZdjHMDA/B71sFIlm399XKpfFqP8u+1YbFqkV1zwo38Yibtcf/7ygH5zh38lCgt
	DDRFfawbnzx1m22ayNZi5IG0+xFzWaWiLoCNeWcDG3jQx9ADCakY9tXnM7r+dFgxpipEV6SXT5s
	Kt+PmYH9IfdNncMpzA1j1YhywshGQll+wfc8GW+TtTcQ/hi5PleHH1FP5QjBZKUYaU1Maz4ks2k
	0CoINu0o+7ZOKOVDixbHzoszBBcckpjHE79heJvIjejo0EiMAnCu8vGJbpav9EmQW5P9qDV2FU7
	CKuKsRgMpIR62Gqqa5I5uq/bts9vct9jQGCzhQhBcAZKuClzb2a3jbEeo5Bk++7ti3FtdA2xROh
	y37+qg1a/PXylSvc+/VsZdmnBl77Vg+Ns6u9xIyfiFKRSoYoDx4Shk6+cUAlGeNoIAOqjRg==
X-Received: by 2002:a05:620a:2e2:b0:944:12fe:c8f1 with SMTP id af79cd13be357-94a741bec8cmr269611185a.0.1796305378593;
        Thu, 03 Dec 2026 05:42:58 -0800 (PST)
X-Received: by 2002:a05:620a:2e2:b0:944:12fe:c8f1 with SMTP id af79cd13be357-94a741bec8cmr269606685a.0.1796305378087;
        Thu, 03 Dec 2026 05:42:58 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba3710721bsm18003777a12.29.2026.12.03.05.42.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:42:57 -0800 (PST)
Message-ID: <e04bcedf-a41e-49b3-b529-0fd2cd3c02c3@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:42:54 +0100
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
Subject: Re: [PATCH 2/2] remoteproc: qcom: Add sdm660 cdsp resource descriptor
To: Nickolay Goppen <setotau@mainlining.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261114-qcom-sdm660-rproc-pmdomain-v1-0-980f956e5154@mainlining.org>
 <20261114-qcom-sdm660-rproc-pmdomain-v1-2-980f956e5154@mainlining.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261114-qcom-sdm660-rproc-pmdomain-v1-2-980f956e5154@mainlining.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=OaENnRTY c=1 sm=1 tr=0 ts=6b1171e3 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=OuZLqq7tAAAA:8 a=EUspDBNiAAAA:8 a=ObfWOrbxz4qQoeE2vsQA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=AKGiAy9iJ-JzxKVHQNES:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX89MKvQ2botWv
 k5ifquSYiY8a4umx6KrmiuGAUQc4YYDzS8zn0S3N0ghf+chuZ0xhwkXbiBFfQBWZjcUaaeaObSO
 Wrc3hkmBk5BtNblqadYMjU+GhqphZLaZj4GYGdnUyh/y2d9WXrqPZpW6h+XAYOSUIjuZOkzRM7P
 sebprERFjzBAUanHJgHxOToagGb9NtRbGvXGQun7f1rBjTUEQSteabNMsdx5NTOv7xTvd2NzcJ1
 0e2plK2YEuL78q/ZipNre+0O+X6b00JrC6uQ8Bn7sKNUbnufpQ6A3vPcj3DgIXNH5CnWCZzhmpw
 0AIYL9IZDqrt9FFe6omI8oT2JjbzjIN+5TN045OT9Hf6lTNnEeL5o4eYr9FPAtsRZiAa1jlrji1
 uTwGZv8NGCM5yqR99T/a/68rLabmwDEFGljGOuGDHJFEvp0AAu47fyTjmXc0JVUZMQILkYIxmPQ
 cugn2JlEkHHguiKP8EA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX1X01++/krdUy
 sm/OyNpwx6F5+7y3QQMESnG+y/AJAroM9i8vQrgMdmihiD9q6CHZ3hvBUULuHpdrQQZyEcwV5iL
 syTWHkNlSQTxSv/dc/fZfi875KYgzWw=
X-Proofpoint-GUID: ONIJKHfd4xfkS4Bl4NHRm2bTCKxEP7Ag
X-Proofpoint-ORIG-GUID: ONIJKHfd4xfkS4Bl4NHRm2bTCKxEP7Ag
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0
 priorityscore=1501 impostorscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030054

On 11/14/26 8:23 PM, Nickolay Goppen wrote:
> Add an sdm660-specific cdsp resource descriptor to support cx power
> domain for sdm660 cdsp
> 
> Fixes: 950c74fd6cd80ae6773aa3bf4cb4321b83f194d2 ("remoteproc: qcom: pas: Add support for SDM660 CDSP")
> Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
