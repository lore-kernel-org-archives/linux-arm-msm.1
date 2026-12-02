Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796225086;
	b=tuRbGrxNQAYiHyBFUriuT2j2Uiz+jx19F+GCbMqpbMDbv9QSQfMNQIfSCzHoRXbIJ/Z8
	 Br0AWIy/kS9q1cQaRcSvkflXEwnThZXsJD/Mn1facBidxSqXyaD1gAfAmKRPCUSW6mfgE
	 5fkv2VRt/TZVtweMy1jt1rKQSIjGxlDuF2OlB26EXK4r4lDRHxYeyENO0VCKlH/frJDU3
	 AX4VI5Q1aRrFNPT96DvfX1tw/m5Gw8dFnH5ZLszgtmkkcxRmrQI9uPKpvBpb96m5GPTHT
	 gmUq3mtb24rFUw4wlpJYqQRqivLo5fNQ+YJanOjfqQcnGWO+ATbjc6FfIedzR7R7E/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225086;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gUEr4x3iAYkRjekADsaKRPljGkAyvDSMEntuh6TmvR8=;
	b=Lb5Tsc43kzQMkH0ahePUtfVPgnNJla8wvWeEgQZ4nKtQGO9IftKt2PfBiVYpgEirlhUH
	 QdHXCMWlAGRDumW7PsRMLHEe2UTRBVXLKtsdiK51Xhbk04OUNSY9tDqzpBMcqEDcE/4vZ
	 +AMS+s8ilsrQ9bKtg/WQOttBzqWIbkjUUkU9b79mkloi7dIvFpRfKC1LrFfaXQ+09ll9h
	 29YVWrjmLmw/rUgoCewp1yRCBMZNHTYf1t9AQNiCkqMl4+C+8MBRNqqnVcbg6bAh4WRmA
	 QLreqsyMXW2vedZFVCp4GXBH6ljOPahaT24delOadamGz42SgUmWrvgszUg1/lzPJUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZCm1BFtV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EvWDXYg1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EE8C606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 15:24:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EE8C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZCm1BFtV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EvWDXYg1
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQJpi1054661
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 15:24:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gUEr4x3iAYkRjekADsaKRPljGkAyvDSMEntuh6TmvR8=; b=ZCm1BFtVahRy+Vc2
	rkWiUyAGIuLJXBTby91Ouqbd9UAtZ7aeE60H59Iv1D2V9hceZMawflawOKFNPo2S
	wzNr3x7ZXi5bq97lqd9IFNk2mmGMI/DSWfqqKkVO6fMbr+NHiDBn4yuGpeQS5V1Y
	l3smzUd8al8ASemLD8McIbGQDsw+QBXNr0n+trcFQrbar2/T0I+5ks9wF2Eg1xy5
	XLbqQM30+stdhLz/uirbzv/kY/syENin6av9t8N5CHInZt/2AHjETg8gAFyArbpL
	mW/ayF25RaBiCjGB2lHVFYK9V2serF5rWfmMY0SRu02FH45AHOJ9otjFZoe/773T
	MYmU9w==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jamhyrfwg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 15:24:43 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5476f5bd009so41669121cf.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 07:24:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796225083; x=1796829883; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gUEr4x3iAYkRjekADsaKRPljGkAyvDSMEntuh6TmvR8=;
        b=EvWDXYg1LkG/62nJgRHhzy79RCxzzGRMwXW58ih5Y4Nl2XREP4wSTDHe0GDi7yedKi
         jx+/AP18xEP0rJLno/FIkMpdRDrYODMQUCyuI0H98k5rDpFp5tJ6F4ojXge26Qpvb8/g
         TkJ1R/UvmU5a+OclMnZa3G4mdwKUXgof6JDBaSGMn5jUmciZmv3uSw+e7JQlgQJTYggU
         l/AGk6/CTOX9XCjZP8FO2dxTDBX3X7L3SaZPZ71f+MkyZU8XIPlgv58z80VRq7Uimaq9
         IMksTq8klpS/bJzIFRBmiroxQ9L85V69HY71SQfsImpEIKkCgvk0/vrBb2YEv9wp97eN
         2gyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796225083; x=1796829883;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gUEr4x3iAYkRjekADsaKRPljGkAyvDSMEntuh6TmvR8=;
        b=Z+59WGDg+O2HDatYXXCsS+rJ1IRpDx2Vn6BiaSjgo0KofQwrTfJy9lhKsJ8m9cwtPe
         HvGTBUrNOtZWU+BqTPqhJ/TUfdBMxnsW/gne3vk5NqsYCQTwPv/86czMbLfY89H1iRVB
         5cFrdT1SPYikfabsMdKzrBx48f5trqdS9cW3wS1I7PU3CQGUt3ZK011as6uvoJ3wi+Sq
         u1sUF/4DS972lw4t6jn6h7tBqnFLC1LlAIqW6xlQTLBOnQbZqK13tHOAorZKGG/31reD
         70gGL3BEvq8Os3/lhokK0TGANf1eMQdd9ELKGO7osIChj46oCR5rY5QYAPXGVVrzm5re
         u6Zg==
X-Forwarded-Encrypted: i=1; AL+hErEH5qAKAWe0v37CqkGOY0VYBo+zkXMdQ7GPKTD4hngyahCJ8WrLe/TUg6nGqHUIC3Cjyw1zoWJqIV/FJ1zQ@vger.kernel.org
X-Gm-Message-State: APuU4Z+ZeVDsIo1Hr83Zbrs+jJm55WC0VMEsY1CpSH+BpO6m1arbDJj2
	5k5Wq4HCj177NiFZZgg5hbVDdQn4XPaq6C6BZ8BNvRhnx4ZdfyzGKDyMfXiPRKYK632cPaVnSzS
	3/jKd9VQ5RlStVgmL9TLPkStJRhbvFnoku8Ty6DcRtoxBhYP3D8o62tYxknJQOfRGptaq
X-Gm-Gg: AZFdTZdea+pmT5YH0j597ubM7cVnzWG5jL94kNbwC2Rr/p8cYyJ8eufYck2ge3THv1Y
	SQnTii6raigubxylfFvuLWDtBQtaZKFFe6ptVH1NLYclp6guaT5IcnR37BZOEVTRlMsfAmBpSWH
	S/OLboHGVHILljZp+bGeLxYrKuuaOvaTqduzeCg2zuCLAHAbWIDoyS8rJPqdXIr2yW9aD9Kh1/+
	IjAae62+ABH4WomPNZAq87Mh87NQ5XLNDsFbX7ZIT/iq2eVGURjGxek1CvzqBT2EfTnaFR4D9uO
	8O7sJxZP/ePMyQElQfAlZVKsSTMfKdobAOkPegdaHzeBT77OXDN2KQvAYbFR+K9VYWhaBGDJLb6
	rLRx1NYTQbo/ZS9/VIwW4xrMwjOGcSJgWwB56wgmPgEsUSAOa4rnx8QUfGHQhe/AWrruZjw==
X-Received: by 2002:a05:6214:1311:b0:91f:27f:9dae with SMTP id 6a1803df08f44-92134a9d8f6mr1053694536d6.3.1796225083143;
        Wed, 02 Dec 2026 07:24:43 -0800 (PST)
X-Received: by 2002:a05:6214:1311:b0:91f:27f:9dae with SMTP id 6a1803df08f44-92134a9d8f6mr1053693836d6.3.1796225082459;
        Wed, 02 Dec 2026 07:24:42 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3ae80537021sm92386391fa.28.2026.12.02.07.24.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 07:24:41 -0800 (PST)
Message-ID: <21f42e7c-1fdd-4081-8f94-680ace89fd38@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 16:24:39 +0100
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
Subject: Re: [PATCH] pmdomain: qcom: rpmpd: Unregister the OF provider on
 removal
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>, ulfh@kernel.org
Cc: viresh.kumar@linaro.org, swboyd@chromium.org, quic_rjendra@quicinc.com,
        robh@kernel.org, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org
References: <20261202125250.183022-1-202300460064@mail.sdu.edu.cn>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261202125250.183022-1-202300460064@mail.sdu.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: zYuY0u8TqetC8qeuT3gRs-xXbkLiC5D3
X-Proofpoint-ORIG-GUID: zYuY0u8TqetC8qeuT3gRs-xXbkLiC5D3
X-Authority-Analysis: v=2.4 cv=EYBd0/mC c=1 sm=1 tr=0 ts=6b10383b cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=c92rfblmAAAA:8 a=VxScbdXH0x6wK50_QzIA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2MSBTYWx0ZWRfX/lzaU8pZVP8v
 siBPl0gkaPtbWnwZ+Vr89T6snMic5mEUMtktp/NA6Sr8swTEiC5ZG1yG1mTi2dkY3UG6PKa4YeW
 P7rF92RFuVminHRAVp/HXoNg6D9JYZM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2MSBTYWx0ZWRfX4j7yRRhLQ/25
 4omQiHoW+9G2nM0+hxTPUWunlMMmI3b84zilYn5nY9K5oHwtBRIqiha1L5JK3ZUPkA9nVuNrtA7
 p3+0ndLoK4Ug7YqCxTXdXppZJXkpICH9sup3PMKK/izZb7hGq5boelJJ9Yypw0qFWaIwX8doc+p
 sSwSvVQv1YwWu+fyuF9OuLVWTv+opi6zJAqGk+x8LizdS87z8zzOSAK9nqSMsa81VIRt8C8h2DA
 RX6R8ueThxQYQlFlkYt4KvxD7XipgIX18n9Wjnly8DEb0l1KMU4tppVqzQy3xgpM6I+ptmkOSgR
 0JajiiDCyYeuLiQ7099ZNO4bdKXJlg6s73trJ6OG0NBH6gmsQuY9uttXKZTmdQKgDZ2vUaiLdGJ
 Fy6pbb5iJrNcZ/JfoiQl3z642nQ2PhfvRkyjHb3u2Yd7YTNjb+DfrA9NV4bTohxL6DYHfHMZFXN
 4VWl9Za+1+zbbHkGhYA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 spamscore=0 adultscore=0 bulkscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020061

On 12/2/26 1:52 PM, Tian Xuechen wrote:
> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> 
> The SMD RPM parent depopulates the RPMPD child when it is removed.
> The child's devres-managed onecell table is then freed while the OF
> provider still refers to it.
> 
> Register a managed cleanup action after allocating the lookup table
> and before registering the domains, so a failure to allocate the
> action can abort probe before any domains are registered. If OF
> provider registration fails, discard the action and return the error.
> 
> On device removal the action unregisters the provider before devres
> frees the lookup table.
> 
> Fixes: bbe3a66c3f5a ("soc: qcom: rpmpd: Add a Power domain driver to model corners")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> ---

Sashiko has some concerns

https://sashiko.dev/#/patchset/20261202125250.183022-1-202300460064@mail.sdu.edu.cn

Konrad
