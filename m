Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796026409;
	b=HZBbnvR9hTJ2/R6ji6+Ymx1g4JZY+zcLZbpz+ePs3sckHDpNTNgXj+tK7H+xGKO9g2Ey
	 6dempARApE4x/BvcsX+z5C3Uky+brI0pnr8RX/b3hNFQBlr6LNH0c6ht6DP6/yIsT9qO9
	 NvU6KXOVM50H65ijpcbiJa9apKNMHdBpY27sm70GQRJTkTHc45UjwNlnXq0AOB627wc+A
	 uQdNbY5Act9UYlvC4g7grDMff8pHHTv6nj6nVK5zzT8UXtylxeK6/asAXwjSRr6dqcLkK
	 j2uWafYoyV9nkFaYgtrInfxh9xzi1kJM3F33uokdf0XHvvyudPfVlhkA145YXoqQyvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796026409;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rTN8SXn/lhYqzFlrwogZvIsfWfj3gdLmFQvnIGSoLvI=;
	b=u7pmefN6vEzllg+29ehT4BdkDsY9Xi65gv7Qdxg0B7b5Dd0+kKNKLxia1WA6MN2t8UH0
	 GxE7O9TTcs1UdxQdeIRj4L8vsLaqnq2KhocqpMikDuTOAbShHuSwqLvAuNqdl9vFBhCnB
	 9ZgtgmQ+2OFbbBoqSv0BBkW58pIyogYWyvUyfdTHyPyr2XXKZKPwbwKFAYS3OwTcafRTc
	 NqbpPYEbNdePtlTlpDFm5Hg73M2hx35hhfZkuBvXHnUyNCSMkw7nXjA/kjitqkLxHWWkN
	 6YrwwFDTQt2kQFkuGlck/EZW8l9NEeKPnbTQ6EfUkRv0QsmfVFrnytKEbcyCGcMxh7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="gHWU/zLm";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Ejx2/tjZ";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC7DC606A31C
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:13:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC7DC606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gHWU/zLm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ejx2/tjZ
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GUQM1298872
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:13:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rTN8SXn/lhYqzFlrwogZvIsfWfj3gdLmFQvnIGSoLvI=; b=gHWU/zLm2gB17oQ1
	hauSdnf3S9ZNbVxuHCYvYstUPn9kgtSQIWUxzn5o1o5TfpHRgIMAP5tQ2oeh03HN
	UcZAqaavpzOy4VsBoit+KFUcDN47sRrMk2N79k01jwpqXm6NLDRfgXvdHQAKGn71
	V8qIaYB2IOHSMok5Gx8rjO7+SrFLjcjPEY31wgfr9Pm5/nC/pvN0seKpIWG1A0hJ
	5g92ecW8qUYC64/CbusdqZXbzK9qABVzw/uT/0uCqLTKmLcjsI39DfKx+bFG0jBj
	tK9b1CAkqeVwBzlI1TckXB7MIth0f5DXc0mEWNKWYI/NKro5RSGPUBKWq7EKatqN
	WegVGw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7qb7d9qx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:13:26 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-945e8a244bfso100217085a.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 00:13:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796026406; x=1796631206; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rTN8SXn/lhYqzFlrwogZvIsfWfj3gdLmFQvnIGSoLvI=;
        b=Ejx2/tjZpl9Kpnv+wjM0KWftliWkU3FhAhaxFTmNdH6bRuFKtrarPCozFo40r0vSVz
         vW1hjZXyprSKFcMmNwzJppau00q9ClUxyU5+axDS5M0asOJJxyXh8VDwUsTgQNV9zImM
         m5kwf0l0DmALBqDc0Vz0TdguzuLM7sRQM2GUlrg8gYRCZcV2bICdoDfmV0RkyfnT47Wn
         wkIr/56XHsr7Mmr75P121vcaasFsjAUEOfvXLtbYUSOhEcKePxFCfeUCWFdtRFS4Ruaq
         UhLKnOvru66qbuEDysrkCX/r/ctEZCwHZiEHMZHDz7THKbeatK8cFW7nWsaMm8GMBGp/
         0FDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796026406; x=1796631206;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rTN8SXn/lhYqzFlrwogZvIsfWfj3gdLmFQvnIGSoLvI=;
        b=qIaJA1mjKCGIvlEdGFJ2tZ3PFE18aMfhVu1g3nJLhan1Qrot1nXDkWikWsHPWHWWf0
         Z0gY8DQ7xLCkkC8GYcHOFrRNtgD8Rcoe6wG3BagMjAztNK2ybeor6DanWkdf5fN0ONjV
         ZqatVd5733CNP/D7ZTl66oFyDpxq5G4fuK+4zcWCP7Knu4Z9vpDKS+aaaIp99CeIXBlH
         v8agwyPLUamytiyRPNfgjRmWQoRc3x9rCV6W+XUDwlGkrSqwBpuLmjzjSBrLCYJGpcxF
         QliszB7N3t0SRI1qci7dn++/RAiUFDPECzqMdrxj0c6XjBZpmB+SdhqSZP+j+9dNRWGX
         qK8g==
X-Forwarded-Encrypted: i=1; AL+hErFdTJXhlk/BGuMlzGD9YHIlOM7q3cKxJrV+B2w8gSP760YYNaQXJyKL7tYcjA4cspqAjFSPkKlgU25/iGsn@vger.kernel.org
X-Gm-Message-State: APuU4Z/rJug4N4BYUsOXil2c/NzDYyQZrGv9TqiP26ss6d5Y8YPSK07+
	RfxHjVk8+MzdIcABJ4qN4m9IPWhBWMPrmRTfiCfi3oNnSM6A+ab0D2MhXqKqqkFdghnn14stybj
	ADSKpgk/oWfi4WPOs0rWr+6t/N4EV7MfC1+t1rJGpBm/bgtycfvCAQzI10BC0TQ2+evQS
X-Gm-Gg: AZFdTZfvt7dLgumFt2fjJOQo1kSbVF7cN7H8009ki85oflUxu163r5NT65i1pVmetS9
	S5cGTtZPnPweV1sCbbRzIcf5qoNKZODlGRrhSliVB6QTC5UfPHx6NIaZRhLELyUTWYKpk7Ci3mc
	mJALSh0pMD/fE/eGZ9XOdobAX0NpkT1bnKisEhYPm6Mjw2sCrhWdy5cRKxKGaXzB8Z9u55WDuFL
	MaH7c0kD65gRCnjuJHBHkXbP4Nhmum+pOO1SLjTdY5qxasoFx+m5AArDTpxOLdeTsqdMmlj35ql
	Wpn4fD+F0lnNdo0n7pUaSmVHqG+UCre8Z1DCvLmvOUF5OIzHh1y6o8ZS/63hYtIfGWuHfGQb09I
	xIc3p9XfBLlcfLMMXG6clNY7/FykbeTtNq55N19VV6By6Oon5NvmK8Rs+RIhDBT2fnVILif8=
X-Received: by 2002:a05:620a:2310:10b0:944:12fe:c8f1 with SMTP id af79cd13be357-949ba68ae5amr5701209085a.0.1796026406060;
        Mon, 30 Nov 2026 00:13:26 -0800 (PST)
X-Received: by 2002:a05:620a:2310:10b0:944:12fe:c8f1 with SMTP id af79cd13be357-949ba68ae5amr5701205385a.0.1796026405565;
        Mon, 30 Nov 2026 00:13:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad010a6sm1148163966b.7.2026.11.30.00.13.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:13:24 -0800 (PST)
Message-ID: <6daedc7d-88fe-4c57-8b71-4154230843cf@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 09:13:22 +0100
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
Subject: Re: [PATCH 1/2] clk: qcom: kpss-xcc: Fix potential use-after-free on
 unbind
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>, andersson@kernel.org,
        sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com,
        ansuelsmth@gmail.com, quic_srichara@quicinc.com
Cc: abelvesa@kernel.org, linux-arm-msm@vger.kernel.org,
        linux-clk@vger.kernel.org
References: <20261130-7242f82796-u09-0@mail.sdu.edu.cn>
 <20261130-7242f82796-u09-1@mail.sdu.edu.cn>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130-7242f82796-u09-1@mail.sdu.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: RWdGxXTpA_kHIhGQdIt3MkhZJAmMSiXb
X-Proofpoint-GUID: RWdGxXTpA_kHIhGQdIt3MkhZJAmMSiXb
X-Authority-Analysis: v=2.4 cv=VaBir1p9 c=1 sm=1 tr=0 ts=6b0d3026 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=zPGdbVjC3NfpPOiwSosA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzMiBTYWx0ZWRfX9sW3d89kVcPU
 sVPdPBEAwmr1rR842+WD6snxtR9/MlOn468khZ9rE5GSn1FpDLayRbpRBBC2qGyhrQkW5UkwG66
 ZorM2q8tUKA/gVx73fR9Qgdbc16s+8U=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzMiBTYWx0ZWRfX/p2jyeO4AVzy
 HlJCLQc1QFGO3dECdgeZ9M4Zz8jAGwbNEhXD5hiz2ovb1QD3YPKGzErBF1AuQxqcqt+55Bw4Pr3
 cgVvWNWiYug5Zhamb90ZL7SBVE7sqa1WCgGK5bl5FonXiqd7iK29ZV0a0oZZkLRE1D0ahf++zXC
 wQSULHdd2miwP33WEtn7rOfKHOLBHpHEwl5QXNONHJJDTtQ1cwlslA4FAAxi4oXVWn19eo+eJK1
 HuzzaOtxy/59JQvesBGAtn97VsTtCREca4SzlNyUzjzMVLcThWyvz+pcS2U+kSNnMmJxnT4SzPt
 yHOrANYYcqJSMPuIjRueppXxACqs8zYSYozwcp9UCyQ9CAtOGFqhL9KcDzkGKyNrY19emLAChyN
 aHaPZJ4QANFI3DsH7+fzmL94d5A7yIPAOItRFQmJqKGy7+Fxa0ntCWeU3DeCRTyC4dvZjSZWalj
 pOJ5mQs/JB73/cyIeMQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 priorityscore=1501 suspectscore=0
 bulkscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300032

On 11/29/26 5:25 PM, Guangshuo Li wrote:
> The OF clock provider remains registered after devres releases the mux
> clock. A later lookup can return the freed clk_hw.
> 
> Unregister the provider from the device node during removal.
> 
> This issue was found by our static analysis tool under development.
> 
> Fixes: 09be1a39e685 ("clk: qcom: kpss-xcc: register it as clk provider")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
> ---
>  drivers/clk/qcom/kpss-xcc.c | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/drivers/clk/qcom/kpss-xcc.c b/drivers/clk/qcom/kpss-xcc.c
> index 97bfb21a5e5e..568a290551db 100644
> --- a/drivers/clk/qcom/kpss-xcc.c
> +++ b/drivers/clk/qcom/kpss-xcc.c
> @@ -60,8 +60,14 @@ static int kpss_xcc_driver_probe(struct platform_device *pdev)
>  	return of_clk_add_hw_provider(dev->of_node, of_clk_hw_simple_get, hw);
>  }
>  
> +static void kpss_xcc_driver_remove(struct platform_device *pdev)
> +{
> +	of_clk_del_provider(pdev->dev.of_node);

Instead, let's switch the registering function to
devm_of_clk_add_hw_provider() which will clean up the device for
us

Konrad
