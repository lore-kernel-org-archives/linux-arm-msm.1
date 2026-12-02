Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796202754;
	b=YlV2Hw/Bq7KRZE2zlgbMQ31c7GWV+Nj/B3XOKrJmSHY+TAxx0RQbk/2IjaMHRWIPcQ9x
	 jSPMV/SgX1Z+GlM/MTE3Tq8a9Xn+F3TikhPYPDx+hn91BiFCmrPC/18UAylrsPEXtxQW/
	 KV0f+1bVwwYJPh2OgfmRH5V409SQKXTSJYQ6nkEaFRHZ0Q7aH01fWOrLv+e9n46QaEOFj
	 GBLvUj90Z0S/YMubiXiLdqtmqkoqxA45mEU6i/4gOyhNN+Vke1pt8E6L4ihgxLWJDUuuD
	 Ft+PtCG6Cv5j6EiEEXAD7APhk8QcFzyuA0ODEkTH+a82ez8zN5SOcQVDQxWhgImdp/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202754;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=e59z/MPLQtuZr42MwkQLvjvI6oco4eGigoBgORt6Tk4=;
	b=35bnlH3UBYI8UAfkegFxkK/bpxCpPAo2QiT438zmLyNCN25ChZR0aWfLtp88vVUW8rUo
	 54wak4hm1qEqDscDgg5aQTB2SdXo8KvuobI8x749Ua+ADi/3lO/3YSsgGpovHz8t1HCgP
	 J+Iv8A3FGeGdiQvjAxp6mLi5vnpd+rp+x7unWtCGHtAM5aFpg2b3HnczTe+JStKvyMGkr
	 wiGPgPTIrYYdPTNsoefVD+q644TPBObtOmJKRuo8mOfDwdkOfUzEJq3rOyBDiPXgj3yUJ
	 hjO2QeU6kqcvPK0FG5ROsDYWhcbN7POdzJnSjtzP7wn/w+6+3+xi931ldmxhX23coUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dU9AUwz2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="d5/eONrJ";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B622A606A322
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 09:12:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B622A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dU9AUwz2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d5/eONrJ
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pJQ1672446
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 09:12:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	e59z/MPLQtuZr42MwkQLvjvI6oco4eGigoBgORt6Tk4=; b=dU9AUwz2lBUCnTAf
	roLZh8MMYM3mf1YjEQ8bjB3zgI/fsx9CACi8Apy5A55e1irGMQhe2pcju4ocktPK
	VL8Y6gVgwn4N7Uavl2XDR4jXtW1LObu63fDhHDcFazMbOWnh3ziE1nhl4Aem+j/u
	IF1rGDxcAIvX0k4pYjbr++0VY3T6xGOcBnH1B6dEcFFt05mY0SI6KbLK/Dlfyz1B
	qkrfZ2FDXGT+Xw0H+dk+xkU1aaWoalj/HissKcf5FB7t46C6C0Gtsl654U0xbrFU
	jtGT5IlaKeKiu7r9JZPe6lz6pu1YriKwXUoXtqBao8YCYfirlSPIjpwe3Yj0hvog
	cqfXoQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4jm2r5h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 09:12:32 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9495e11a684so65390285a.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 01:12:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796202752; x=1796807552; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e59z/MPLQtuZr42MwkQLvjvI6oco4eGigoBgORt6Tk4=;
        b=d5/eONrJA4rbrm7CDCdmyC3qViYQZ/ZJDkBl44oGnzTPB5Z/Wlyv/St/95WNC44Ijr
         lMGkV/9ST4CfVexmYpwpmopg86FpqMXUpsCCkkB6AcZpO4I8bvWdoZQAMupSUrlTAenH
         /PJ+pvPT2NY/9KiwODfXTcTU34NXR5ybRHLNigrS3bHS3U33C92WySk/bfalYMSdwLb9
         TjGSyhKK+T7TrVtzeDPdwFZMmq7xmLzKkoey7yP0jxTw3VzTmD8E/pLCcJsTTQ9hXDfV
         mrBWFAAdQ139JtTE8aOZKKbuQS4dxotS+K6qITdJ3Tqq3RCgn7KJ7ktbjF689aWRp+1S
         89pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796202752; x=1796807552;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e59z/MPLQtuZr42MwkQLvjvI6oco4eGigoBgORt6Tk4=;
        b=xlsiFyWcKWShrsd2YnblEl/Z1UKmr5xC597XpYBgrS3P+yxx7A57cIEPPs4Zl070a7
         p4loE9Hqs0Ok0uoy67R+MXpmenHYUDCsUmhlqavvmKRbQ95wmTq6Un1kYqgEzHz3BHW5
         o7cHW0nrG69+3w3WBf2k9GjTan1biN/e37V6Pp+Oo3uw7pV/q09zuJMh0bcTdeuMfm+d
         GKTHIXTdCT/eREBoTtS/4hqYkxuDiKn25WfZteD7mHh4JyS4w0mdydn2GDoHY/rfqpEW
         7gT745HH67FMde9DecF7F3nQqqSS0SAhtlkA1zCENZ9gI8wtF2lHAiIyX4CqLe80qUof
         UJNw==
X-Forwarded-Encrypted: i=1; AL+hErFO6XzjzHLR6wRGy4bmRSEvSgu7VVevwlFiNa01/wFrfK6sP4rhweKi055sl4bq2ofgFTIvrsV+wrWAs9rR@vger.kernel.org
X-Gm-Message-State: APuU4Z/iLOk0ivObqbULZedI+nHwLSRyHs0t7tSQkkpyFygnu3abQrco
	HcKPfV5ILqyBghDBn2kFj+pufFZVENbcMRea0cIglSpLOKKbu5sCy6HwphYmEMlmLAvR7q2DDse
	4fYDAZa+483nJ/jbEHVymjO3oC07TW8bg4orgE3O3+i/0TldNMdt54KCMkjv6nf8r/0Gq
X-Gm-Gg: AZFdTZewiH+EYIx+Xe2XG38i+Qsj2ZinPvqd5qNzmSmDz4CnavmorD59BzDcyl1JzL8
	VfLHRKG0pbdDEzQb+rFppR2fN9iXydqcV3VwfaN95UEruRBzcFC9MxaGKXtWJ48lNpe8FA1vRw3
	FpQ8sL/4wWItrJHyrVndXgiQfbIyE8+Cs25atzrjART5CHfVN+XvQctDzA2WqI4K/xfbl49wSBc
	1A+ifj0nd44MwJuSC5ipdk+3e7X1X0htYe5jg3VX1xZC8NINAnvEJeM+li5ZbX+nIEpp+ITwsuu
	mZWO2YdbGt2PA3QaWizJW65mBoDPxnVe9bj1ofRGg343xSu3z4xqIcwjIKa/bjrLlu4BZ9FxNLI
	xl9t60sGmDRqfhkQrGYvOHcHuKS5xbjG59Pi3lKD/YTynvnFTLyTmxh3MMXoMcFrqOwuUdQ==
X-Received: by 2002:a05:620a:8cd:b0:949:821d:98 with SMTP id af79cd13be357-949baa042abmr7246834685a.4.1796202751932;
        Wed, 02 Dec 2026 01:12:31 -0800 (PST)
X-Received: by 2002:a05:620a:8cd:b0:949:821d:98 with SMTP id af79cd13be357-949baa042abmr7246831685a.4.1796202751452;
        Wed, 02 Dec 2026 01:12:31 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fd431524sm340430766b.32.2026.12.02.01.12.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 01:12:30 -0800 (PST)
Message-ID: <363658ad-1777-47a1-8e0e-7323ecb0c4b0@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 10:12:28 +0100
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
Subject: Re: [PATCH RFC 2/2] firmware: qcom: Add legacy QSEE secure log
 support
To: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261202-qcom_secure_log_rfc-v1-0-9eaf98f14605@oss.qualcomm.com>
 <20261202-qcom_secure_log_rfc-v1-2-9eaf98f14605@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261202-qcom_secure_log_rfc-v1-2-9eaf98f14605@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzNiBTYWx0ZWRfX/K/wRJ+4UfOZ
 Onvm8EbjrB/vJzrTXW/YqhVVHdSzFK4tvX30ObA+QKeyEnaUzKb425W8e49gQ0e12Mys8nDdC2Z
 /VDsygHP9ZGJSvoFefqyzmnFyNQf+eE=
X-Proofpoint-ORIG-GUID: dt6xTRvfvZpV2AFE6U7twpHQApiKMyao
X-Proofpoint-GUID: dt6xTRvfvZpV2AFE6U7twpHQApiKMyao
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzNiBTYWx0ZWRfX2bToXDv6fZP+
 Sc0Kf2BqfEpiJO79AQ/BuQpIbP5kY1ku3mFH8Q5SadUTd5a3wFCIr1O39DP5dk7wnz/O+Rd8tii
 +6YLa/jHrM5qBNINMTxWJjQOg1OkbdWNljVg/lKdLfEH8AsnunACcoWYD/eooEIS6H6u8240rqa
 pAep66+yVP0zMrT80PiHRqwU2nkk8M1sUGT3sAA/9G5ct9T81cE/pkhqH7eR4Jd+s+DILuUj+PY
 iR2dZ/DjjbUf7bLM/EBB4P6RwukbHxX5WQ73FHWwC0/jzLZ3MYXnJ9We2ZOfVhZdIZEbQDn6Yle
 IDSV3YBG7iEPZDam2Qw/x8w5oeneul4lGXj5hnO6TLtwZJ1w3teLjBWyOJk0MuRIDvRMXRcPFc1
 rB2ODLFDKcHQleUFSCY2BpvVg8TFVuq7SsPsnKTUhsn30UKt2+FquX7fg4XgGJhyOvGlRJC4dRb
 Xx5/GAHccD33ZLUXdFA==
X-Authority-Analysis: v=2.4 cv=KYBHIgYD c=1 sm=1 tr=0 ts=6b0fe100 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=Q64SjOJFQPYYhJSO6HcA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 spamscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020036

On 12/1/26 11:33 PM, Kuldeep Singh wrote:
> QSee log(or TA log buffer) is owned by kernel and QTEE doesn't own of
> it's own. Implement new scm call to register this buffer with QTEE where
> QTEE maps buffer as RW and RO for kernel by imposing access restriction.
> 
> The qsee log read mechanism is somewhat similar to reading TZ diag logs
> and be done in userspace.
> 
> Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
> ---

[...]

> -static int qcom_secure_log_mmap(struct file *file, struct vm_area_struct *vma)
> -{
> -	struct qcom_secure_log *log = container_of(file->private_data,
> -						  struct qcom_secure_log,
> -						  miscdev);

Please massage patch 1 to more closely reflect the final state of
this file (renames, placement etc.) so that this diff ends up being
smaller

[...]

> -MODULE_DESCRIPTION("Qualcomm TZ diagnostic log");
> +MODULE_DESCRIPTION("Qualcomm secure-world log interface");

This is also something p1 should get right

Konrad
