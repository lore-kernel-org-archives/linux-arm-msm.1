Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796026419;
	b=czwfifjpuuJ1fYzljXaWnctTuyWjgSDmLHxS5Hpy8QFUg1MQPGA1ruxqAGG6WowEQMzF
	 FOpN2AwYSFWEqKfbYO1M5wbiMFma46WMI5dxoXy8u8UHZl1vDfrYllLa1va3HV4uuVn5K
	 mawhjSgfmQeqWv4J2CCd9xCgOIg4T4TEsSrRcfGd3wetaMRbku8vwOKUjv/voeciENlR/
	 mnmbm+Oz8yERifSHZBlEySFLfjSit2CIHdEX8dKvMTYSqN7QxtkXaEkC4Q3UR1MzN5RqV
	 2hg4fZlH217Jy1YxYvvFIqafg5GH6eS7CQ+Bh0YFxkpA8RXwroiR5jB8j7guHNn0XbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796026419;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gN2amuhVTbzbCzWqHo9+wsAmLyTgl24wqJZmOEDhnHI=;
	b=OuBtojjqUY1Hm06t5fYgmLZCDEem4yIEluOwuKFZrRtfXyAmLJ9jtgfUbgDmSWeE21tI
	 5ZTM50fIQD9+PH8DRJ2n6W06zIY6sR6Cv+fNDCcf5//AYolyQsmgy5jkQy8HZqPPn9Fnh
	 KPRvNFnndxrwPaSFd7CVDylvKs//0q2pOGPCeXDe3tiIKeHohwuxlT1giWKurT65l1O0K
	 uM1KigWuCPKwBzGIKah84MmcHwO7E0QusCQetutHKZSN1HRm3HgDgHNnJUvteqOxZ7G0N
	 9gLgHP2CukB9PC1mT/GrRpaf6qziOIKyMNMjxuiVZwnQ5ZLah+HCqs8umKZNj/+//JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P9XIbzzs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fqiwqtER;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5A3F606A31C
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:13:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5A3F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P9XIbzzs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fqiwqtER
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GTUB1298853
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:13:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gN2amuhVTbzbCzWqHo9+wsAmLyTgl24wqJZmOEDhnHI=; b=P9XIbzzsbzqIje75
	zgmhJ//n7hcpexepYykffE1jGjaLNdtfqU1Oc4hSNd6rgdkZksT/CywauR+xwmuA
	gC33tp53q68Md+jqiKbp0woseZloidkGVPiOMRBGKycDKSSbpRLGqhn4JqGbEgDb
	8RFuqf1wyPuVa3SNdG5OqtRsNy/GsE93C0JbxL+ZhXRY9DUTNARjl9c9qOpYwQyk
	1JeAsPkEpqfotOFmT6tJpjX2Z/cimBrAEs2PIkx++PJlMGInqRtfyp4rckuJyss+
	bYoXuX2SAyZHXGmx+6p26irJ+ln+OWVNwy3pM87tysBbPM3/PwY5dBDEyHlyb3/p
	DB9t3Q==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7qb7d9s5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:13:37 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55dc507006bso9975091cf.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 00:13:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796026417; x=1796631217; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gN2amuhVTbzbCzWqHo9+wsAmLyTgl24wqJZmOEDhnHI=;
        b=fqiwqtERQMb8dkD4BJvVQ/ShippHF/4rjs96VKDi1aBH2iAFkcA1IP5plrckX3xsxT
         LXuqF5vPzKJPkAIm7V9VV9Vyj7Cp5lKJtw84gxBRqY1DogMU9mxB3rkjADnSdXULA325
         Vqx3iWZ0kZnjn+wwcpIkO85SyCWvk23Wl2FaG9fcUa86XAqWXxkgfhG+m68C5/JjfdBP
         sIRewGkvnggjYeeRphab4SaX4JUKgskkUie7bv3WNDTXXOeYeIE0oAQ4Uj1GkHL69RXb
         FknmZn78bUMXb29g/ki1XQz/KkBUrFtxzCVXShhbsxRzDxcr648KpDk4dR1LbHDwhoqc
         KkRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796026417; x=1796631217;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gN2amuhVTbzbCzWqHo9+wsAmLyTgl24wqJZmOEDhnHI=;
        b=cfj7qx+MXnzI0lJK/+U2wPsEVzgQmZ+P8wA/UBY+3KMHzaAo3wglcCl2xJdq/mpKFS
         IzZInNNUFLDR0NhUJfejTrGoqhadtiFqwh7RuC7pFijjLRaAVmvUCoEHUsQrgjoRpQLx
         WNG3j/kKQ5P4qSCGKeIDnxL4MQ3W257VN11uLP9/9gDysH8QVRXwU6c07CnK+cQgI7AU
         z/Z9U8mivSXw32dx8XHo+FgVXm9h5j+nTdluHuEkfH6hSvzzoNpsi+2O7tWYEMS8OKxd
         Gt2K25pu23CKPO/Ysq33QdPy0kdAza5sg59Dp22oQtvb3UR0kquUcrF5TwbNyqAnmBfW
         Cvlw==
X-Forwarded-Encrypted: i=1; AL+hErFnl8Ac72eZTKwuSTWvXwyrPzTJW15K0XyaXu5ZgRT0mfm8VfYuux4y2HT9azlZxyqUpUtgrodKfe05o+uD@vger.kernel.org
X-Gm-Message-State: APuU4Z8hjXG3gnuGtr5EIlUnXAqo2KcQ5PppDyXLSGuAVRo0TaGwoFxQ
	ZTEl7Yb3u314fYIakOxZ+cAuicrDS3XQblKJR6+FenWcI7iqrWen4XgFymMgblbrXzUTx/G+zf9
	bcLHxvL38shZr1k5Dsqvz/1gqezCCFt13A91BN9ikrOYxt67EzryfZjA14Q05dhiN+T1M
X-Gm-Gg: AZFdTZd9hq8TkzJSp3IsQclta5RO9UNZmFAb8ZU98VGnTN0LqoZRGOdkWvs8V8q2nfo
	CyVNTqQUMNieMPbI56PtlYkuMqfWqG0XTduEGlXd8oPTEwRmdzFb4Ynv8MJ1C5J+XDEc1RcE6y9
	TpI+41BBMibydRYC39hj2Rtft9Smb4Z2hRcQZMW9EBsjP9NI+DLRCnJO/3nQXm6eZ7p/O1yYzIZ
	1UWgUB+L/wdML6ORsEwx4izvbq2elI2dPrnjIWmwXSR1+cyjb2hbFFyIAAv46kxvZblpyJVPtZQ
	jsiIE++BOGmmidVR6IZSeu2YJLml+HQAeiaI6FPnPEKCs5sLVQQcbgpqm4pZw/0uKHeCBcrjT27
	eT0x9mAi1wrrpoj0zzNoEmUGD2Aq0IjIZQo7nb1T5gtth1dEXrP3KrxfVpJ4aPUv2k9xdyCU=
X-Received: by 2002:a05:620a:6695:b0:949:a3e7:e0e8 with SMTP id af79cd13be357-949bab1195fmr5028752485a.4.1796026416952;
        Mon, 30 Nov 2026 00:13:36 -0800 (PST)
X-Received: by 2002:a05:620a:6695:b0:949:a3e7:e0e8 with SMTP id af79cd13be357-949bab1195fmr5028749685a.4.1796026416496;
        Mon, 30 Nov 2026 00:13:36 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae66053sm1134961466b.19.2026.11.30.00.13.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:13:35 -0800 (PST)
Message-ID: <991cf8a5-7340-40fe-9f63-18a18ff98a3c@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 09:13:34 +0100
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
Subject: Re: [PATCH 2/2] clk: qcom: krait-cc: Remove the OF clock provider on
 unbind
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>, andersson@kernel.org,
        sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com,
        ansuelsmth@gmail.com, quic_srichara@quicinc.com
Cc: abelvesa@kernel.org, linux-arm-msm@vger.kernel.org,
        linux-clk@vger.kernel.org
References: <20261130-7242f82796-u09-0@mail.sdu.edu.cn>
 <20261130-7242f82796-u09-2@mail.sdu.edu.cn>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130-7242f82796-u09-2@mail.sdu.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: MnAHIJu-A5hWvyu9-GDaoDWZ03-Kfsh6
X-Proofpoint-GUID: MnAHIJu-A5hWvyu9-GDaoDWZ03-Kfsh6
X-Authority-Analysis: v=2.4 cv=VaBir1p9 c=1 sm=1 tr=0 ts=6b0d3031 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=QTMbMz9O-ng66QJmYPcA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzMiBTYWx0ZWRfX6mziWC+1pcjo
 sDkaGHGQ4INFIutMaM9vEAo8w6TeRIYn9Jf64EgU1CnXhOo+jyEJ5SmyELcRJwg74SK7YpNAr9L
 L10i5NinHOozbHP+u4BduE1PFRmIIX4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzMiBTYWx0ZWRfX9JSgvIJ0PlKS
 vajKWHh3iXJG2iSqziejPcGj7lGMT65jBQVtG3fODKnUrGUaGo5chsIK5/+gNcsdHdZZEMBBxmy
 ClbkzWca9779VlOAnrhiPAVzcN/yQWZqLn/TnrvdOAN+aZEE7ud9Z9d9SFECaDQPcFZEO+pb/5x
 T0tthlHnVeQmJ41ueF1lRUkT/xRcwp6NjP4RjpOqceeiaDOIHHn297d2Die5rNhaHci8BV/rbs4
 GaP5Qx2JkAkWAEy7rzs9aAEBloiFOTuEwEoGJjBEYBKawUA/KzCzHPy9MbZPRYirA3x3fIXcbGl
 mS2mlqkwkvgZQmTJDpDF3DUN+7cwpfVnXg/4o59HMYniY6fGG2SIqUzfm3FVMovsEG5s1uvqBlU
 b7PgO31BEm6duaQfV4ryWOGtkA0HAkA+bOQqXaVc32HWh1CoIXVvxViSwhMpZ7xAT8JKg+18rTO
 4OZxnmHAi2PmBqw6vdA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 priorityscore=1501 suspectscore=0
 bulkscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300032

On 11/29/26 5:25 PM, Guangshuo Li wrote:
> The Krait clock provider returns clocks from a device-managed array.
> Unbinding the driver releases the array while it is still reachable from
> the OF provider list. Remove the provider before devres releases its
> lookup data.
> 
> This issue was found by our static analysis tool under development.
> 
> Fixes: bb5c4a85051e ("clk: qcom: Add Krait clock controller driver")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
> ---
>  drivers/clk/qcom/krait-cc.c | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/drivers/clk/qcom/krait-cc.c b/drivers/clk/qcom/krait-cc.c
> index 37fe990ef6b8..cbcff3726bcc 100644
> --- a/drivers/clk/qcom/krait-cc.c
> +++ b/drivers/clk/qcom/krait-cc.c
> @@ -434,8 +434,14 @@ static int krait_cc_probe(struct platform_device *pdev)
>  	return 0;
>  }
>  
> +static void krait_cc_remove(struct platform_device *pdev)
> +{
> +	of_clk_del_provider(pdev->dev.of_node);
> +}

Same as patch 1

Konrad
