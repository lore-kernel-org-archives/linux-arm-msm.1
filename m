Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032955;
	b=VIMlzAaanCcSMy5lb05HWhppPtXcpH6e0HuobYJf5hI/+eBniFzkeRwEvtD86egZzV+A
	 uIXK9NGwmGExqBRHWMHE5BvII/UGuR54ntgDL8skh0CRFEOXmWXusx1bsNP/6F/TDFDH/
	 K3hcU3zntc870aadQJ630Xj6VTMauhlY3IzOeWBHQ5EGKje2wE3xxy52rM2zAN/pmeAfS
	 uckAbNzh7J/xM1rhrgZ83pNu0JgCWeSJSNV2FhRIsLO8bJg3erEPQ82nI7CxynIupR/Lu
	 lxX7rzo46wvbiQzjVs3+ShlRmkdTjabEgLpc47yyeztHn9nEn5K/BtyXEhfAn1C7TMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032955;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JXHRwaWnB1LRlVnptIeR6k+LHSzg0luLqoC2D00NHuc=;
	b=4DH4AGeuF2rsh1dO8BAHUW60zSAHsHD7OT9FtdB74RNGZ69KlO76PZ2xMDu6RYAKSqTw
	 XYMES8vVKqDKqjHufQrekD1H3XZrGAv6shqG80adUNu2di25jBmh5PTuVAr33JRwapHSc
	 eh0a9m/hthsp2qAerP7ZeLyYrch6gObbk/cMfqTs6iUsU45CcT4MBOIJOgXiakOInho0B
	 klhiHFbfNKA5mygzd043WbPArjGkhKR/SsREmXjtbdL6+Lag3rnpPrMXZMwJdWXbx+AFf
	 +fa4jpGlVXpIZKWhFLTTJLyhiCm6VHRkag1O07Z9IEBwdghs3wFjhexHcdFXJuT7O8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M1VydG79;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B1B4taS6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26AFC606A31C
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 10:02:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26AFC606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M1VydG79;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B1B4taS6
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9Uruc2612611
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 10:02:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JXHRwaWnB1LRlVnptIeR6k+LHSzg0luLqoC2D00NHuc=; b=M1VydG79W4vSRKLr
	hObnsYu0fd0ChV4x3tTJV2Fw8bDz57dwFLQVbfxqLEN2ov/9RkGKD2hp0Ih4YS85
	o9PxGC2WOdatT0kLbuULI1Li9t27aZXH64/G6rBdEh3ChKXi99NI/C+1iGutNkqO
	22nxnOtt8BPLUkWPGghjlE4ZrdGRBjbVWEh6T2lvw/LEW3ffIoC6AYzwVvK3+rOS
	wmdxYJ0ivLohkci4azMocFNb4uoc0OaTY0PpGDuz6T7epLehvIDOMFPGOoqaMEXP
	YCx/Vf8JbK4QycM1WszSckkqr0lURCTYm2skaM4+GnbbzUNu4B8CdIGon5zEsdB0
	owgRBQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qus46g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 10:02:34 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso23377821cf.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 02:02:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032953; x=1796637753; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JXHRwaWnB1LRlVnptIeR6k+LHSzg0luLqoC2D00NHuc=;
        b=B1B4taS6RrsVhr3ATbudVpWDxotbTGsJCoM+y2ykd6AG+SiSILTchqT0CtmLd6EAP4
         iQ4St3g87/C+hLr+ueqwQJcc4+u4UlzFdTWYrAIiORTTBSFP7cwrqtCGtFTYKPIFgLTD
         eHnrT4TRAyVh0KCnESIPs5fPcI0BJDA2jeCtpaK1aTBSZAUdp8wa+izj1gUPsTKrbP7Z
         9yN8LzBpTrVBi3gvq0i6wHZJzo6o8BQ6IFn5svao5p3m6jrYe6zTK1QskZC1BGGCm0Zu
         cUwBXKRDWMknK/mwXsvsWFwcw1cEEEtGAy1EjSfWdEC4Jnoma/SNpiShuuFSOlJlP2C7
         9OtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032953; x=1796637753;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JXHRwaWnB1LRlVnptIeR6k+LHSzg0luLqoC2D00NHuc=;
        b=lXNUl8DxFBC5ssEui+wJ1FD54Z6BEXP6PS15j84oaHusONZAB5b/go2hb6qBSLdj9a
         gg6UjnogGuZrWI9SIHXTjbrkB2YF3fjQj0xi+OSL+CGfuw4DvQQ9ESfs8eiSZvo+bRXf
         pIIYN+BRV2FY0DHSWIyNTKgAwkYbVkPv01gYfahprfkfj+sN7Po6yYmsUg9FX/zwA/so
         TWzl33QtRRtZp6QVoG8PQs9Pa4nZ9PAAQKLX5XbUUk1wkrZfCl8rnCqaPDkAgV3WjF6K
         7RjDgcun/MNMnsSttl9tXWjcTankHlFeCn8XHT58gYhNqqNKJZg/FesygcCjM28aVAqE
         KXng==
X-Forwarded-Encrypted: i=1; AL+hErF9gm0ZG/EL+eOANmz0wHyr5x3yDjWGdAcY4osmCjZ5l7TwygyW/oXxOES4AR5JxsPLn9Wcf5uJqerZlrnj@vger.kernel.org
X-Gm-Message-State: APuU4Z95i609b4WC85D3cJ9oTnaotMnWJNT3mG6nIpABh5hcr0DKf8r5
	1mndnPLOyv47tZuCIZKR4K/j61Z0ara+9uR23c27VV9I7XiKDQdUU4whphDz/0AMLRUFs4iEKHD
	7rB9ryluWQbElX6tHWELPlKY/suQZnoxcsegE+5wEmb9ADfDwL/nj1bCmCzGTS/ll31x7
X-Gm-Gg: AZFdTZeJlVHNQRjGbmGGKfoySkyff48VHi+fEusfZc3+q/+9tPwSvZfTNMkR9rC+Xg4
	fE4HsWqnODHiS0v6X45v59WabeQh0FTvQ3tazYa76Ptj6hkK1hfGZwFtNq5tMvP5weRHARv9BxZ
	IexCHSvZBRVW1qlPwIrrLBAKNHVYg8JteIU+2nfy9H9zpJ7Xt31Ocsjq1ipoH1Or5JP+3Fk8DtX
	+RnCcLgR9IgwalyQwMpkNHXp9mZ1SztLs2CodflD/W2JPJ/b6G+5Xx8WMNo3M0UmG1LlimumYJs
	YTASvVYd+O4/FcGcU/fPDhjIaKPxsQJF9Wh9K2lNqZJvtmvMto61MJvJfxUyWmjetZX7PZ8sJ11
	aB+RNSX2LtNYv3PgX4G52MCZ2d0FQlZz/G3gux5akYZXwMIJCsCQzxky1BdfAZ25kwSvxPM8=
X-Received: by 2002:a05:620a:a007:b0:949:7a4f:1604 with SMTP id af79cd13be357-949bab4cf05mr5822466685a.5.1796032953435;
        Mon, 30 Nov 2026 02:02:33 -0800 (PST)
X-Received: by 2002:a05:620a:a007:b0:949:7a4f:1604 with SMTP id af79cd13be357-949bab4cf05mr5822462485a.5.1796032952884;
        Mon, 30 Nov 2026 02:02:32 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370e77d8sm13712316a12.14.2026.11.30.02.02.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 02:02:31 -0800 (PST)
Message-ID: <559f6ec7-ec8c-4856-97a6-d52922321a86@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 11:02:29 +0100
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
Subject: Re: [PATCH] remoteproc: qcom: ssr: Check kstrdup_const() result in
 qcom_ssr_get_subsys()
To: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>,
        andersson@kernel.org, mathieu.poirier@linaro.org,
        dmitry.baryshkov@oss.qualcomm.com
Cc: elder@kernel.org, sidgup@codeaurora.org, rishabhb@codeaurora.org,
        sibi.sankar@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
        linux-remoteproc@vger.kernel.org
References: <20261130095354.671481-1-gopikrishna.garmidi@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130095354.671481-1-gopikrishna.garmidi@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: sxDlZrP7DHu5JitNCxl7tRORcEvGo8N0
X-Authority-Analysis: v=2.4 cv=C4d8WgP+ c=1 sm=1 tr=0 ts=6b0d49ba cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=pMAlaWWXQHOqz7T7TJkA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX6nDL1GTfI6s7
 XbH232sF4mVoXLxendugJPWKIQNIuYvmhkbWrZxYKehRxKZKSOCUIMmxUbO2N49NEVbwKp3dQ+h
 79wzSs4sy9ZEryFkOf+BGJf2JsbfMNRyQuLlUqc+XlyWKdSE4RXFk+w4b8cmuR1fW5UFI4FLtwr
 Kwlz0XBC9Tx4hWVxRcFEIhLztln7zL2NbEcLOebXfTKygThg5cG3sOjyew77qHevuMNzgHUr/T5
 5pmatp5nDwJfnsphNwmYb6l3oi31KI2Z8w9ibqXGQ0mn+Ku8r6KC62sXqG/LupCg/xwBMAUydfC
 pKEzHJL0lAqOdaB/CXDxFI6hWxwoAp8AIF1VxI8MNeT0SBvssfsFO8coktun9AgSJGO3zYyRNsP
 5Zj8lYrgDKWoM7l0seL5OgnnInPSWRoWVCHbamLcWCCSu2bv0kK6uBiLxiHA2D7vshxa8LOtDdk
 hDeh7xiGX0rfZ1/BZgA==
X-Proofpoint-ORIG-GUID: sxDlZrP7DHu5JitNCxl7tRORcEvGo8N0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX9A4hD6Yr7kLT
 Bako33t9kpkTqhpY7WOwwAJMf8zWQ5SyYK2BM6H/KmKYYvYtdc1gRxBU+Rj6pKHUCTey3Gh5Z94
 aQ8jon8YbhbyV8b9PGb2Pqgn8a7a6E8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 spamscore=0 suspectscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300039

On 11/30/26 10:53 AM, Gopikrishna Garmidi wrote:
> qcom_ssr_get_subsys() stores the result of kstrdup_const() in info->name
> without checking it. On allocation failure the new subsystem is still
> added to the global list with a NULL name, and the next lookup does
> strcmp(info->name, name) on it and crashes.
> 
> Free the entry and return -ENOMEM when the name can't be duplicated.
> 
> Fixes: 5abfe5cf0b83 ("remoteproc: qcom: Add per subsystem SSR notification")
> Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
> ---
>  drivers/remoteproc/qcom_common.c | 5 +++++
>  1 file changed, 5 insertions(+)
> 
> diff --git a/drivers/remoteproc/qcom_common.c b/drivers/remoteproc/qcom_common.c
> index 5294e327f158..2bea0c3a61a7 100644
> --- a/drivers/remoteproc/qcom_common.c
> +++ b/drivers/remoteproc/qcom_common.c
> @@ -395,6 +395,11 @@ static struct qcom_ssr_subsystem *qcom_ssr_get_subsys(const char *name)
>  		goto out;
>  	}
>  	info->name = kstrdup_const(name, GFP_KERNEL);
> +	if (!info->name) {
> +		kfree(info);
> +		info = ERR_PTR(-ENOMEM);
> +		goto out;
> +	}
>  	srcu_init_notifier_head(&info->notifier_list);

If you switch this function to use guard(mutex), we can do direct
returns here and above

anyway

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
