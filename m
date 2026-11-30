Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028892;
	b=knq3uqkA9X0obGoMBk9RTy6k8h3TCPBP2GuD867RjtePHuhkCqYf0AOFUlE97vaJbL4R
	 AKIyEkIHcQhyQRv29/LbXoHVC3ip+jT033xNBKmapnOTiQJd7feua626oAERDngI1rc0j
	 ONTfc8lG1JGaHthtykmo58IlL9hAODwRhOLCDDles8nND349dgR02U5/bmp0fWM/cjOX5
	 xSPZMaXUoU5/x0trEqBY/mOsdiy+2s79V2JTCOKww87MkmUhzyYsdM7BRCSVf89vJzD2J
	 Q8x/d2zD4MWgRLnC4Fm+Oa/LkeL80POKlufZzNlsAaEbh4xf5EigSNNVdVApA8flSkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028892;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=M0dLqtrIvZ0HF6ZoEvYaErZFbL6Sfyo+YY5KdrgIJyE=;
	b=tKQnCc4/4iF5/nRN8CDV4azcwDuFey3g6zRlqLfJL39bvI0oiHTRlmphvQGWcV9ak34w
	 mQ5lc5c1rxWjhe4FFG4UwpkMBGsDEIWZsjXooRSd4gjSZX+uQNAlWJ0TM3CJGYntTFRFd
	 Xh6ZQYVvUVhcMj/01zgP92kTLNVrcRL8uGGZnmL/M5XTVA0T7Dra6spil+G0I0lindUW2
	 GAH/qEYlKEBYaBdJDwQ59gyIxpEAf+EsQixlsXZTicAUiTWxiZoi7ehojhkp1aCzGtVEN
	 ZGKbu3NUs/jTydvm+lbnYe5fMO+kpNSdkUcnO3nIgVetbm2i1NCgkJiiIOrlXWGCfKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JBMFu4fS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NtkcZm3c;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 408AE606A33A
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:54:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 408AE606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JBMFu4fS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NtkcZm3c
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GUqq2039725
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:54:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	M0dLqtrIvZ0HF6ZoEvYaErZFbL6Sfyo+YY5KdrgIJyE=; b=JBMFu4fSRTYdJK9h
	2007PUiV8rBIDa1m/HnvH4E5wu1Q7YGl35/YEAQzTaL1RxXW67t/VW5coctdAMQR
	Gtwn3A7+UbxzMN9cN4FTlHeve68y6rtuvC90+ug7aodKUMBDNUVkfS/+J8jyyS0c
	kPl/kNp/QluTNHYOACZTUuTp4+sepfWJVkLittIfcNDbxXcEYfQZ7QNkhqTae/By
	q/dQKrkx6sZMyxDDG3t0x+yhvnkvbffa+Z6ssv07GE+seA/mkg1RrMbMxiHBICqS
	hzOuA7Ssn7om8nnsPUASqLXeOINOkwV8XaUDywBQ4VzUMHVgsn72SH8sMOfQ4hjl
	W03GRQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92quru0m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:54:50 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-53635fe2335so15029681cf.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 00:54:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796028889; x=1796633689; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M0dLqtrIvZ0HF6ZoEvYaErZFbL6Sfyo+YY5KdrgIJyE=;
        b=NtkcZm3cNklwcMCeFynUcjXmTIRfNX16ElbZF3wPO3mk1UptA2gjuWGKoz0fUroIuT
         gdlsLDY94Bm8dwVDb2VF9Uk3SrZVKKJsTDUmbPAA/jo2M5yG9wnbEM0enMjYkTqqWD3w
         z9hZgPoDw1RUtZSQxZc9x6xuAGp6jVisoi2vGpVhAujhT+g5ivHsXjSaUTRid3eCqdU/
         bIuBlGpWYB/gMdOM96go1hzm1rGskZjSwSdayJqCZEvaPzajfzHKLct6V91EwHGXIedn
         qznwH5YdRQS3T0n0G5pb770TppLPHAz0yEcof4TBPCjw8tE/HkTVzpJujKfAV7qJhR96
         NETQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028889; x=1796633689;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M0dLqtrIvZ0HF6ZoEvYaErZFbL6Sfyo+YY5KdrgIJyE=;
        b=NdMGalez9qFJT/OCkGeL2Rhe0UQhKAeMvnaeT29F8XeE/op1FV8Gtgr7RrqN/rj58F
         MQlX+eD1gV3tC6XfDGCFw6gjy3JH9pK7Efw68wNNy4DXR5qWeK7KeOzwXrKxAuqZoZjQ
         HQ0LVxQ+jK73PtehHI9hTtdZo8iz6c8VPcLnrYumYG/e2nR8wpmCeDIq9j+PHGEKcEIC
         5D2IHOolXgA35ErJAvkcqbss++njW34c9Dn6KnOkCBCyVTDsv7ln1Rn7YnVWsoBjEmhn
         ItxTNuRxX28xQPozuDCGUzfsI4i9p2j/lMxXcKWqUVKXrZMLWDBjiZ1uk2bgpQ/iltj5
         46Sw==
X-Gm-Message-State: APuU4Z/JAVRNFvF9/yfgTQqBm7G4oHH3GiSNLecpehBoei/Ihp4xwsbZ
	7LdiMXCJv698nVoQHWjZ0wvtrNbSL093T2hT2oC/MYfviSA1ZOSeTU+lzkE9fY19iElguwa5cz/
	PbPABEBER2K68QJ423dgvhZ/zr8S6gIESkntljIK6JoQITmZsekZrHHC75I3Un2JsK4pr
X-Gm-Gg: AZFdTZfgdjUocS4MsvAEH8CfLzKH9XgWdvkp7QjVdYb40DLN+E0rhq9PXOkL/duI4pK
	rlAeub+Crq3J1wssEmuO+2P2TCr9ehLhAYZUZr5W4ao1T9nCyJKKaWagcVsQ3Aa4pPFNOxCla3z
	SfN8nF44bZTNZCLTuUH1iTWcodp8vcFa4uXz8zTMIAIUBlrzQXUiVTEZbsQq/uZgD40aQ3q5lPw
	hasgEwQqPdiiU4bRx8o+tZ/uBgoxMoEF2YcCFctE8Fsk535/h+bCjHgHiERR/DHF9gC6ROZ0/Fn
	wub+O4FNfopeF30trqVLhZCXXzk9/xnKa83DYY/FZc1j+9GVSOSRG074hw/JdTacTJdUFeKaFix
	i07d9ts9dqj+vqZwxHbs/6Xhltxg1PoscI1pT1+ytX1tu1v9WIInh0J4vr45jz+zx7G7jtBA=
X-Received: by 2002:a05:620a:8b8b:b0:949:5a32:af48 with SMTP id af79cd13be357-949ba96eaf6mr4749954685a.3.1796028889445;
        Mon, 30 Nov 2026 00:54:49 -0800 (PST)
X-Received: by 2002:a05:620a:8b8b:b0:949:5a32:af48 with SMTP id af79cd13be357-949ba96eaf6mr4749952385a.3.1796028888979;
        Mon, 30 Nov 2026 00:54:48 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba37108c8esm14251828a12.31.2026.11.30.00.54.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:54:47 -0800 (PST)
Message-ID: <7807a6d3-1bdf-4a5d-9f55-3a8c2f107aca@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 09:54:45 +0100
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
Subject: Re: [PATCH] soc: qcom: rpmh: Return the first error from
 flush_batch()
To: getfeus@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Maulik Shah <maulik.shah@oss.qualcomm.com>
References: <CA+m4KrAaEbbZywwCq38BqvTuh9dn2+23br6N3FYxB-mix_+R6g@mail.gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <CA+m4KrAaEbbZywwCq38BqvTuh9dn2+23br6N3FYxB-mix_+R6g@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 8zSUypZ_aZkxEhmwHmBNSEnjKZv332V2
X-Authority-Analysis: v=2.4 cv=C4d8WgP+ c=1 sm=1 tr=0 ts=6b0d39da cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=pGLkceISAAAA:8 a=yL6Hs2UbvR_GXwSJpO0A:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNSBTYWx0ZWRfX825hbgGmMvdi
 TbzPWdDxJaewaXDZQmh3PHqdOlZsrF7XjUKQqjYun1AJglu/eVtiiS3F8BfCEYJ+o1SvhWrNn/N
 dKH+iAr2B3zehLO1WDOG8I0JiWivUUfOZh2uAhlclh/UkaftXKUQfBu/Kon3b77e++OWaoNhLQ1
 y6HPRb6Obk1T+L3+HNjRy8gLOFS6xNdk94lRnWf42F2XU6JSj1NodiZoqL92NPRd8zfkImSk7zx
 gMyBqeCI5FR+lAmtJ+A72TARZOlKZZsz9j3x0vKUfngeLsMJIeWIa5x9OBKLxp2ybJXCzJtQscA
 JzSDH0x/U94/GIIGchTb19z46yMkq5k/r8TS7JJd0eNvXQx8j1KNGGAcGTstBkN259etYPEJ8gB
 Hz1wxKInpF0FbqzWrduFVmOVJudkC/ml//mh7lMoGZGg48ukffeYwaY5RqVANMmc65oGQCsvNEh
 mwUuyVoeofd1FLVRWpg==
X-Proofpoint-ORIG-GUID: 8zSUypZ_aZkxEhmwHmBNSEnjKZv332V2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNSBTYWx0ZWRfX6G6VcCPk+mQ/
 vW2bFi0Ghk6KOtNEutgFj4rnW5QyKkiG0k+7jxGlnw5D2PY8r0QRSte+ST7u2hVuZJ7bxmXpSpf
 1I8zl/+eRlttyivisMmf1/JO8v1sMUU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 spamscore=0 suspectscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300035

On 11/27/26 10:31 AM, getfeus@gmail.com wrote:
> When a TCS write fails, flush_batch() breaks out of the inner loop
> and continues with the next cached batch. A later successful write can
> overwrite the error and make rpmh_flush() proceed even though some
> sleep or wake commands were skipped.
> 
> Return the error immediately so rpmh_flush() stops and leaves the
> cache dirty for a retry.
> 
> A mocked TCS writer returning -ENOMEM for the first batch and success
> for the second reproduced a zero return from flush_batch(). With this
> change, flush_batch() returns -ENOMEM after a single write attempt.
> The ARM64 kernel and modules also build successfully.
> 
> Signed-off-by: Lee Youngjoon <getfeus@gmail.com>
> ---
> --- a/drivers/soc/qcom/rpmh.c
> +++ b/drivers/soc/qcom/rpmh.c
> @@ -334,11 +334,11 @@
>  			ret = rpmh_rsc_write_ctrl_data(ctrlr_to_drv(ctrlr),
>  						       &rpm_msg->msg);
>  			if (ret)
> -				break;
> +				return ret;
>  		}
>  	}
> 
> -	return ret;
> +	return 0;

I think this is intentional. We may have a number of disjoint
writes to different endpoints in the same batch, and some may
fail, while others may succeed (and not have any dependency on
the prior).

Konrad
