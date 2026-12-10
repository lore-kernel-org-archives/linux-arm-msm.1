Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900380;
	b=Pt/q6xyKbW+1TSy7170mBIxn38jeySXhcQFo9PEHQpf9ZWDT5+w+UigLDX1XWqM7aOb/
	 cQifYcMmYq1p87rWVXfnF3DKFTpyg2ZyQVkqWuu74VzzkYZzu71Takke88A0rzbibDmqE
	 44C7D9suc0N6CW3D3lSM4c315m8mb/em0GzB1iRbfF7c6dej6e6jjNiWk1OczCBwDZZbf
	 P/+qQwmis2topPsexJOsq2gsL0uBG2Ozu9Oub2V7fCt0qjsLnBk5tuKZaSJjlayD4eNFY
	 HO/HY345c5C+aJ5JAEC60Rdg31GFqFM3AWflvdfkotyipfvq8YrloMGRqUYupeLJDlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900380;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kiYYiMJiP53IVnMSO+LTvW66Rwpnr09/GE+/26VPLf4=;
	b=MsbrUCQa67y7k6BELWBJ9dWQY9sqjFJuw82iVA90ydvKNI/+y5ft7FR8bJPb48MPGLHJ
	 kYWn1cRjCEi5RkNvL86QBhPhfs14v6pds8vdmIACmjFQtfuM1k1UZPvVJdbTBnWDA/du4
	 3dUXtuvarEodRt1MtTuqyhMVYO/t8TVeOzFCQd0CCb2/9bF9l4lUdyOph552MMn3obq3d
	 jlozw7aPuk4TahOO5OYQ/y+UqLSu6ESm4TXpE7hoaH7G8zSY1vx4UeOhQ17V0YM1qbDqI
	 NjTh2f8F7XTE/UeEzzr2ANsG5WIZ6iMcOKmcKq0v5fJrCPuqeXyhfeNixZ3n9abVceg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Zpe5ytsq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z+hBPfsD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B7DA606A31A
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 10:59:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B7DA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Zpe5ytsq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z+hBPfsD
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA691Vq4012871
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 10:59:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kiYYiMJiP53IVnMSO+LTvW66Rwpnr09/GE+/26VPLf4=; b=Zpe5ytsqc2gDwARY
	ACzqa5Qihm32Da0ztWHFiScuiFe2RNlNFd+8sMj/0S8eArs2fwHsBirT3CkvMsTR
	hYOyMnChV6bdii/xgKVDHb7QTAO0X4RpQJE3d8lnSXUAAmi7nGEIyvzEiGTmI01S
	0l08hA2s9yp9Bgz1UAq7pn0XRHOShJfUIJBttkT6Si8F7BuHW7yWVhrTtWvTcUOe
	co7xepd3a2q02/HdOAiZUkxCXhc7gHy2b7S0p6a+wERPAnJ2i3n1tgsfTXMXKy7J
	IzqUOnyKBJBATbJJs5o7LTTziZo9X8jvH3nXqTkb2RV183siW/eCeJ0yy0o9ddxI
	hL+UgA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfpje91x9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 10:59:38 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94965dfec53so42678585a.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 02:59:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796900377; x=1797505177; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kiYYiMJiP53IVnMSO+LTvW66Rwpnr09/GE+/26VPLf4=;
        b=Z+hBPfsDSuz+o8a6/qXFkytI2DxKj2mD1mtLvXsFtM+zMJKjvOnZEeGhhVseDg7lfJ
         xt8XeMe334+F0gxEsBJXJWq9oAgYI0dW9K0avbSJsKB/TVQCVJK3iZwN7TGpjv8m/Cdo
         R9FhAmPcjGCDhfwnX05G2FQhdduq5JbWhxU+dkLFUAF9tBmQauBT9/iefTNhZ31hH3ZM
         728Brwy4AQc8dWeB6/pqt7Kz+WhtzXVIqrgkEEIveb6g12xfVJHCwy+jvdh8oRntrf9l
         5AvU/FmYqzNDcC60ff9QgCwjAJpRY0rqPBEpAtgBBIWY5neNkglGOkfzXQhdygpRzOGK
         rBMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900377; x=1797505177;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kiYYiMJiP53IVnMSO+LTvW66Rwpnr09/GE+/26VPLf4=;
        b=BLq5tPOkdy5AstBh5Cm8T492YRFs8KjlNYE0yzA53/0r4sqD/KvS2ceAI110pXbAuf
         PxJP2ijhYTif0U/J1z2U+e80R/AAqRhNp8mBbCxay72Z3btohCLy9VFkicFZKWV2QhQS
         /rrjFpQKWFdW8wuSiNfnToSKzHB8TL4aR9liPLURuuWVz2NQJIHiGuLiv4+umLl5N2KP
         KxvoUA8npjaDe2x5Xt2N8aNet93/8IZZVkDJY8RLc/vRIZqR15j+rCrbf1caUNcBR3U8
         fuzUJkRyW2oE2E4aXkvi17IIwegVOFHBA1NuYF+cFxgXlv10c4mQvZcZHPTGU8Se4PD6
         F4+w==
X-Gm-Message-State: APuU4Z8snDhr4Jp23Ut2+kI9tKb95hXy8ZIIrPyQO6QNRFiBzkVGX/K5
	sHF36BPHtVcBZHOz+2yIANJrtuvxv+V+80YlaG6ap+NqmGPel0scg0hFhe4sFZN6ys4o+r3rnrK
	8UkMQ4/KmGqt8v3GTkC31fCQf17gGpec+mysE0Ds+b1lMJfza6dLHEzS3XF+TzwgIC1NI
X-Gm-Gg: AZFdTZfrup9hUlo5EOws6mtyuEAfNRx+24sOgyGMvpvddlVZCccK0y1tOrgI3Q08yeJ
	beA2w34JdHqurz6gXY2McMatvadWxEszYdQBRQ6NMASlMhGVLHcZLUag18uAK0Zib7Q7wIQzMpt
	Z+d0AdebZSiMCwWXFUqXxJN/uKODQocHX3+0UPCfBmn6Drwr1eOaFlipTvkm5wlDKHrHHEM/Kl3
	oLqAbRsjoFwipEX6xDnMrGVsoWPQwdIDrz/OYow6IRBDzlgM3gj0Xr5Q5ByU6OP0Kx10z22j/TM
	YLjsXe11v87LVrtYmvw5IU626oUw/qKQeaZOzR6QEpPqJvqbwK/M8ToQ5kIDuW95WR+ZbgndJx6
	IGGh6Ie52EBty6pX06JS0f2jE8cH6wW4wwXfoY65CKhTIatD/1yDsUJ0EWcAOQky++0BtbSQ=
X-Received: by 2002:a05:620a:a181:20b0:94a:8a50:6871 with SMTP id af79cd13be357-94ac9341286mr623399885a.2.1796900377320;
        Thu, 10 Dec 2026 02:59:37 -0800 (PST)
X-Received: by 2002:a05:620a:a181:20b0:94a:8a50:6871 with SMTP id af79cd13be357-94ac9341286mr623396785a.2.1796900376767;
        Thu, 10 Dec 2026 02:59:36 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be666410aesm1591948a12.14.2026.12.10.02.59.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 02:59:35 -0800 (PST)
Message-ID: <74cd36af-b763-4cab-99f7-39e59354ea8d@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 11:59:33 +0100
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
Subject: Re: [PATCH v3] FROMLIST: remoteproc: qcom: Fix coredump segment
 addresses for relocatable firmware
To: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
References: <20261210-adsp_ss_dumps_parse-v3-1-bef12d250bf8@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-adsp_ss_dumps_parse-v3-1-bef12d250bf8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=EdJd0/mC c=1 sm=1 tr=0 ts=6b1a861a cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=TzCugZT-I-DhGONBxkQA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: QLaRH0WnM_8DwxlfPJCGE7BaCL88fnQi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfXxnmMPjLwLaXh
 SXZjiI5IX/SEsXJAiYk/duzJf2RhsxTjIpbJ7HzAxKpV/wfFTsDpSJQiKacgngJmNqduSsHbsw0
 XxMnB1GpQqcX3vXo8bOfBH3MQB03ERPon9J6c57BXfNSifm9WaJYlO4JNjFVCqNXfhDYsLxwgSe
 LJ9nweq/aFoTyS2h7oCqGZctfl1JFb10lbKlX/+MGrv+tEY7A+7dtCwzla5bDsrLuEguVEIHRzz
 b1m1BWc8zhInL97VkBteMm3bRIgGdf9TC66VeuFLcf7F7lNfJkQB1uvg53FIuWP2EYA1iu5tbCg
 ioo0E9O+trv8ojlYGOUSWvLoIWVNunKx4IeQBaujQdZKcIvpygEyOETnZ3e/R6QsWIjoUModJAy
 s8b24yymI2huiG77AbuaqaHKiVfWKFzt3RmMAMZ42GZGbY9WG5CqxsGVT0Ezen1mfP8ZpTmaONa
 oVIsH/CgUGjtJCUAUag==
X-Proofpoint-GUID: QLaRH0WnM_8DwxlfPJCGE7BaCL88fnQi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfX6dnf+D4Du5k5
 EeQHnAw4BPQeJ0naQXTKlOIEDgQxCfzBPrbIUG8pFj1yS/KlEbdzp8ooveKdtnh22S8qj6bLEYQ
 lDyXfKBzVB/0V41FuOlXZ76nI00yGQY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 malwarescore=0 adultscore=0
 priorityscore=1501 suspectscore=0 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100043

On 12/10/26 11:58 AM, Anurag Pateriya wrote:
> For relocatable Qualcomm firmware images, the loader places the image at
> a runtime physical address that may differ from the ELF-linked base.
> Coredump segments are registered using ELF-linked addresses, which the
> coredump framework writes verbatim into the output ELF's p_paddr and
> p_vaddr fields.
> 
> Debuggers rely on these fields to correlate segment data with symbols for
> stack unwinding and variable inspection. With a relocated image the
> coredump carries stale link-time addresses, making post-mortem analysis
> produce wrong symbol lookups or fail entirely.
> 
> Register each coredump segment at its actual runtime physical address.
> Update da_to_va() in all affected drivers to match the new segment base.
> Apply the same correction to the MSS driver, which open-codes the same
> pattern independently.
> 
> Fixes: dcb57ed43d9e ("remoteproc: qcom: Register segments for core dump")
> Reviewed-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
> Signed-off-by: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
> ---
> Changes in v3:
> - Fixed incorrect rebase of the earlier version.

The FROMLIST: prefix needs to go, too

Konrad
