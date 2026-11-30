Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796033676;
	b=1jfgMbtkyHH7TW27xHzfVVlIjSmxzlsL+nzKBCY3jMQOh53X0zaZIjmw+8T056XxsPiH
	 6YvXDp7XcQV/almw8R121G+zChLclxMFaIqvWyc1QzRJrk2ur2hykm3sNUYqFJipYASWm
	 Du8lVW8b1q1EOBVQ8l7r3uiJ/WxOqYFKMzgqEHHCczmGYK6fn1fVs/Ju0/b+oiadH8IM2
	 nyW+Cedc4k7Ul9bzisQBuOLAb31HiHbrU0qyBOuMj+VHN3YqFI+Vmg1IxTPhsoTY+KxWY
	 aj96DfKc7ST/u29BINM2Sy0LX6m+AknXdKDq1toS50/uAZYT6ysI1VtvLSCEF2z8ODA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033676;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uhmuFrUnkt3BNBGoPcG7/8D3y3/wmpmbQrXbRvjEPbA=;
	b=zGFCWz9ADIslcMJmC2s8ddlj9iT7jLbtG8gx8t/ToheNsBd27zAUUzi2QlFznu3Rzi0o
	 2z9XrZhgapL1VdDRVQZr2BGOz/2+RsHkWmoMfnNB81aSxj9ltwiyAgNX93aNXLqtFYSoP
	 1DEkWJ9qXOBQMOMD2XFCIz5k56chiMd8Fj/u7u637Q9sYsPvPU8IorbtD6SvJwf39t5Fd
	 4pP25lE/h+4vvnFehwjMId7IywcDHGuWo3IPcarkWe0soqOhVlObycGKc5E4bOpV9X2ys
	 MBk+TbdRUZFTIJAWWQ3Msk6+4MZWutFu8qvdz7/FUtXAjxZvUis+QC+uLSYAjm7x5RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MqnkfaN7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cgGsAgaY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA839606A32D
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 10:14:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA839606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MqnkfaN7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cgGsAgaY
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V4WS3220119
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 10:14:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uhmuFrUnkt3BNBGoPcG7/8D3y3/wmpmbQrXbRvjEPbA=; b=MqnkfaN7AglzHiAD
	Q2mzzzHireq5B9LYyyM5GukjIKv1u+jGEXErc9Ko0Eki/ShllZ/QiIWlp4Rq1trv
	jhOyIFz9iZzXp+xLc4/6eGihuWOt1cIZ10xNuprnWFMFxKqCf5W/m5JeXkmv7RKR
	51rpm/rDHxqyZpOXX1rbbhgWZWHKWcTtwFERNX0e6J3OQEv/DFLOVK1VCIrQUvsk
	9PGDr5xJMWtocj5sCPln2jVw1aKl/m4gsd6K07sw/xEKzwzwycS6vNjNCr689naJ
	XqxSlbXrSkkpxO4Ofoh0LG+Nd6iwybudGvxIuxn6aXy2vQ33hnOCwFw6zFx2EvY4
	jZo0zg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7mnep4yb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 10:14:34 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-550b1b21674so23046261cf.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 02:14:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796033674; x=1796638474; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uhmuFrUnkt3BNBGoPcG7/8D3y3/wmpmbQrXbRvjEPbA=;
        b=cgGsAgaY7ZLTnV4Jb0tLmKXQDERgeLnrgch7FHx0yu+sD2mDUJsataSCIVAm9OhbuH
         ULH3ExpZrxOoTrLD69lsI9BafNDoe34hAJ2LIH2XC5IoEIx3wTBqu+qsNFCW6+Ceb37/
         ZA1NCe6Oc1LmUWe10L29lO6lpmN5eNwEHCbOEjqW+NkwPjq2QzC8SoeGyMkac1zReSt4
         8lDlD0+a6LURzV44p3mONUL59WCfXmE19yVvuCifKbE4EuzpWHCH3lLsP1aJDsse/BPD
         02u9AWJUHL8MMsEqfDfmN77pu8ydKkLUeMTuAzaaXyqm8paDqqclVvYZMIsKqTE8Nek7
         LsGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796033674; x=1796638474;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uhmuFrUnkt3BNBGoPcG7/8D3y3/wmpmbQrXbRvjEPbA=;
        b=1FdYjJmjPeVt+llhz5AivzW16hdhckF+2k72jYmQ6VzDMluL7MGWCng/TXM2WViwC0
         eIWwrjj3KBWEs7y6EcFI8LCq4c9DGWvD+u7WalKFUoO3iS/HTMsSopwR9e/djV+maLIe
         rcU3Pe+jfW+27u1QEtdvutVqEbQRbAZPxrM65Jkx8yRAZBvzvyVtUxScw0Z8/PFCzMyP
         sZHVhfNGTTIX010F03sljRE9kwWrt2C0Erv5zexc99qMYO3edbneFxd4MvCGSBjVIdOk
         91k8ydP8S0vNy2lh/MXrWRMwdPNmpaOWaLXcpyXmCOH7pyr9pEKOHguHKqrwomEzjM5T
         cqeg==
X-Forwarded-Encrypted: i=1; AL+hErFAGPZAiRMq8rFSszJ9dGowYrxXkClnZtlFoK0PJ4pnU+hJbkO3wYf19sAqYWA8zx2h3UldKoSr6vDmrAB2@vger.kernel.org
X-Gm-Message-State: APuU4Z+M7DrfDWbq7BRXwRrE9hzVgu8HiOutpUG0kwhcYBmZ+iO6pCJl
	zBfSBsRqbs6QMP6iXKlmYkBSXqYJ1Ohum1xNRj6kkSRNkoIyKo7DfgEgPsehy6vmwZZ7BIIRre/
	KYtq/iT+2vGc+65g0yp247SFjWX96cB3v9QfiQ5Yc2Z1S1dRRB7jLx1L21dOrNr3HmiMu
X-Gm-Gg: AZFdTZcgdEiIVTEAglGqlntukLdWLh8pgdrBpUWGT6NfMAnBmOHETMRlk4iiKoSPazr
	wU9528S66mc0PBGEw34dc5MXse8j/z2NPhChxbJBGHhRJOK38GoefASwhJPXEt8T2/7VG0dNAEq
	RsDzzjwz4zW27jPNsysvcRSpMNJP16owZNliU70c19XSrGlAe2h2iNjvf+AWKk+o/OobAiceB+n
	GuY5TLXeVkr1aHhbWTiRHom++LCc2u0XbbjpizqS64hFUVRfnpbc1V04AyRgk7SwD3y5/8dI5Gw
	tHEkp9mg7rfHxOZSWrCJUHC0H42EgtYPkbxDkoWeV+9Ho7YQAUUjQ9z/oMBBVDez4vFvw/Eg9BA
	ZaHGsQYP34dzmIo/PfRWRRLrDZF8hBUrw6yJLfhKQCCJot7xbewAeBPkmILJ7eIODpv1Sy6A=
X-Received: by 2002:a05:620a:a50f:b0:949:a6de:cf5 with SMTP id af79cd13be357-949bab1db0amr6203300285a.5.1796033673835;
        Mon, 30 Nov 2026 02:14:33 -0800 (PST)
X-Received: by 2002:a05:620a:a50f:b0:949:a6de:cf5 with SMTP id af79cd13be357-949bab1db0amr6203294385a.5.1796033673334;
        Mon, 30 Nov 2026 02:14:33 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae6872asm1114698066b.13.2026.11.30.02.14.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 02:14:32 -0800 (PST)
Message-ID: <421153ed-d665-4907-8900-19d6ccf735d9@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 11:14:30 +0100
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
Subject: Re: [PATCH] i2c: qup: scale the transfer timeout with the transfer
 length
To: cookys@gmail.com, Andi Shyti <andi.shyti@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261114-qup-timeout-v1-1-ab3be931d506@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261114-qup-timeout-v1-1-ab3be931d506@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: trfTjB1oHcyAs0Fm8dSEh7veRVmjGO74
X-Authority-Analysis: v=2.4 cv=Rf8FmFtv c=1 sm=1 tr=0 ts=6b0d4c8a cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=Qq8Bu9NtBfF62FaPkMwA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MCBTYWx0ZWRfX22BheH8KgAfa
 zh6y6QDOC614qxUnLRudXA74vCiQGV+jDUf52ED9CehMkgyBS2u32QhnFKEllFZdzRUOT7Srzcx
 9WiCT4OkBI0hGJp7ShM3ezk1mbejax/xYtNL8rFoprkBmto7A8G2ltdMdNWVSfAcpaOd4o0xzY3
 qmN59HbrSf5bEAQe/7CTcBW6jy+zjBLqMh3Jco955DxviGT2yy1jKmCZC2V8yKAn8nzVxU/MLAQ
 Bt91td3gs/wcHsjdy283vztjdgeBL22ZuwN4LUlHHuwK7LCyVT+vAluyyEFCCSBDIIQ2Re7GZys
 1KQXKdQdftJW4agol5rxd99ULgid9iQZzwHNOvP9XGaxGeFo2jjS9PNmaCYMaYqDHelTWvW056S
 xpZMozL6JHttVZBkREoeWF2ESCQBE49fvE8cvf3YrWQr9m/MdsMZ1t44/v+4ehWqonvOe8nPZYI
 oM3hnbJO+ebWa/y/Wsg==
X-Proofpoint-GUID: trfTjB1oHcyAs0Fm8dSEh7veRVmjGO74
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MCBTYWx0ZWRfX5RRqcRHsQqQy
 UpE2TAtuwN6ooMagERlby+z4azAoIqcTvzhtwtLSUpt9Ob9ciMu4vIrx1zE1and5o46lN5L4QGS
 WXDCQnY3hFE7Z0EiTpeIx0DKZoEF2VI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300040

On 11/14/26 3:02 PM, cookys via B4 Relay wrote:
> From: cookys <cookys@gmail.com>
> 
> qup_i2c_probe() sets one transfer timeout for the adapter, sized for the
> largest DMA transfer: TOUT_MIN (2 s) plus MX_DMA_TX_RX_LEN (128 KiB)
> byte times. At the default 100 kHz that is 2 s + 131072 x 99 us, about
> 15 s, and every wait uses it, even for a one-byte read. A transfer that
> never completes therefore stalls its caller for 15 s before -ETIMEDOUT.
> 
> On the Lenovo ThinkSmart View (APQ8053) the FT8201 touch controller
> sometimes does not complete the first read after power-up (about one
> boot in four). edt_ft5x06 probes asynchronously, so for those 15 s
> every module init waits in async_synchronize_full(), and boot stalls:
> 
>   probe of 2-0038 with driver edt_ft5x06 returned 0 after 15343275 usecs
> 
> Set the timeout before each wait from the bytes that wait covers: the
> message length on the FIFO and block paths (v1 and v2), the total of
> the messages in the batch on the BAM path. The probe-time value is now
> only the initial default. With this change the same failed read returns
> after about 2 s:
> 
>   probe of 2-0038 with driver edt_ft5x06 returned 0 after 2353169 usecs
> 
> Tested on the ThinkSmart View (msm8953-mainline 7.3 with this change),
> 24 boots: touch probe 0.32-0.35 s, and 2.35 s in the one boot where
> the controller missed its first read.
> 
> Assisted-by: Grok:grok-4.6
> Assisted-by: Claude:claude-opus-5-5

These tags are obsolete now

> Signed-off-by: cookys <cookys@gmail.com>

Please use a well-known identity (i.e. your real name)

https://docs.kernel.org/process/submitting-patches.html#sign-your-work-the-developer-s-certificate-of-origin

We may also want to use the new i2c_update_timeout()

Konrad
