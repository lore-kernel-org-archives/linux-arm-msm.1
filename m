Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796196702;
	b=JMsTX9e4jh0aZt0Uq3stbTPHG4Lx7zbdXiZfOtWXR3dGGVy+32CFcoPT1IYlLZJdwaj1
	 de+/4WLiUoVC/8aNO6HQCcDh2yCAWk4Mwy7CbenBPmX2Ftu6PSa4E9796PjsPWXWvAO5A
	 Pz4wpL0bsdcSk9iU6N42cN7kg0d6y0QeCDRKsM2B6SIUu+cPkOQIDylI8l80F613WMfjS
	 fxEy14grEbS6iCJevHb8Lcow4EDkGTx1D5ItRk5N3/bjp5IMX5DzyJjXm5C8J0RfsqHoG
	 c5cIHDpp/b5/ErHo3kQr3uwP+b7K7Uj+KEvgTVJ/lmtz00LLDoaeGAvsrNW6Y2kDYuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196702;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=48ehkpVtrBMI1jvzBL8a7QP6Knj9V/SLOwPaDKxdj4k=;
	b=JN2Rvb51oKcMaCLrKCunDn/Z4Q8I15eMV20lXGifdmW4ihFgcdRjBGoTxJ3656RnxFt9
	 gkmKrzscAsG09Vi2JKiww5QCLLo5KEvJN9I43hwlOCKpJ/Pwy808Q+Iw9+m0fc3Q0vc0z
	 TDVSTYX97qbmi0pPECCF1b/VB1RkbyJJaPNQQsyJyxcKKGcv9MDgI8vb7VmrjJkM5C3/i
	 TN7voIm8DkUkXMjcw0i+InCsN9HD+Yz94VLGU0CjF8WruXD+pJhU/UJw/OLutGQnc4ck2
	 jj+lVIN404uFyjbCYQYAP6/kSU7VA2Vjfw47nwYjrv/Al+J1ZIBZN3q+y0uO/dLuQAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MfWbIhUf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=geSrx5PA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9852F606A323
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 07:31:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9852F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MfWbIhUf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=geSrx5PA
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pBjh3684826
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 07:31:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	48ehkpVtrBMI1jvzBL8a7QP6Knj9V/SLOwPaDKxdj4k=; b=MfWbIhUfFm31MO4d
	/wiKjRJOHaxElCckqiweg64gLgpVmWiRRz2dX5geUvRrZHGg9NAXe1editLl6wen
	ts73iVRQMgw3nWAabz7opuAOqmKUO5fYRNaD+rUVkg7+CPydSEIBaW13T9uUtv4x
	aIlOMmg69jv0P86Fv1l6OXn1BK90EF4AU0re0n9sqwZyCFXVaLWfHZonIWRo01uK
	VnnAm2QXYcI5IfVxPwF+65TI7DoQRTWw3i6Am3d3+4GTj6tDcQyjEmSCZnbHWhyO
	KQgF00dvq+uMT5XXl9ztwEBmLOT0rDVeL+XhUFFjJ6Ykuq9MzkqfsKsYFDF6OePn
	tBujKA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k1abs9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 07:31:40 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b41b099809so10947791a91.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 23:31:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796196700; x=1796801500; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=48ehkpVtrBMI1jvzBL8a7QP6Knj9V/SLOwPaDKxdj4k=;
        b=geSrx5PAwoHu73qj1nlCgOa+tzLyrpedv/sjJTRctRkrAiuWdsF/3ilOYURuHZOEVX
         6BJVkm4QLkTfCjJ5TdPffoL2E1hQkbzYxkz8Zc0exUmfLNE2bBLX4qLcDgvvTRIpuX3b
         7Ai2ivxudWcDzysuPS5IEpdssvOTq90K8f3BHMY6UXtRm8lTZ0lmDiCH9gRZyEs/TVmy
         XdBlbuG/9kQpeK0Nt/daHy4qgKTUlnjl2jKqyS8vUp8th7Zv56cuphw6yjeq3iZbnsO1
         YoO17vaJN2mc6FODmjw/A4E7bSjEvlJDkFN2jZDohP+zBwnzPzK7d9l8x/hlAq9rXyVS
         8jDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796196700; x=1796801500;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=48ehkpVtrBMI1jvzBL8a7QP6Knj9V/SLOwPaDKxdj4k=;
        b=qHlrNEZR3UBd6X3to5Tfhe1MEfcSn9DfNknXv376Ia3SXxMVzBjxi2BTNsw3J6Bp6z
         VEvDnZ6I5O6LVm4qS8ZWl77hDMgUlyojfce/pxssNoRvlprdmIn2u+PVnmA+aLqULOv3
         Ztgj8T2eeYX0IOWOXyVCVmwEGgnNiRz2ttVsgzbCUg6N9mnwSASNJMjTT8EhlOEPo4+x
         ImHGIE1yr2rydVAbusaSueFOYu2S4AkZoM3w63G/0lhfpFqFN6DnXdQbC7m2+1cP1kcF
         RmRYyL1YVWJnscdbEuBlpTz+3ibz2PsoGZWGxlws/vMERTNl5rR781ChndV5vfO7vWgY
         6JVw==
X-Forwarded-Encrypted: i=1; AL+hErF6kKTPzQ3V34ClV6KEl1vXBYDt+0ECmbpBZrfCVyXpNl3bC/YcBY/XiptlgywR7iMPkY8W+ffJdgMVtlJE@vger.kernel.org
X-Gm-Message-State: APuU4Z+VpsdI7hNsb30Ki0AKqonoSgHLZyyewiLgHHYtPuzOsOWZNMrx
	MtoqBu8Kss14VpYkshaqRvkaF7YKCioFBtwMj9PejvnVGSrFVM1FtcCm//YGcVZia/wTmVwSjSv
	gR6QYxlqNU6gqP/8X+UCsSg2BasA49LFcZPorxOOFSIW4F8S+hMg4A+6mDIQ1EQ6QnAIB
X-Gm-Gg: AZFdTZfsclfzMOG+nYJIKgEEir9TCJbt6nrttcBqYx9DGBbCGb90g3pTVbyEp7XSwrr
	4hgbNI6lf2U+8wbDjk8ea2yiiXoff2ZtawzSVcLIwJF8+JAhbJPMv92TTu4t3QE/FxNCOll06xs
	fUJoh6cK7/qRC5rCyaygqFPgh400tlum2WtyceYsm3j2yKlR8957lCzam2TfgMKvTTjUNe7GTrv
	QlTg3385BPizp6aDUSdo6u0XZ8dtoAqoOoOXW2VNG2wEp81CJDYm5AczmwndLatgzZmppaq+58M
	b3IPOOCyVpUtjCgg2pSsqbN7jw/CbNSGREuUtAL3zzsz0NRgTPUqXZyEHw7MLHwBNrBb6MDvbCG
	Q7hF+KC0LTM9yygoZaPP0LCPGt6eRYt1I53hpsWEbRY9/UQ615EGB2TV0d0V38tYXx9im3ETqf8
	s=
X-Received: by 2002:a17:90b:3d92:b0:3b3:b621:4026 with SMTP id 98e67ed59e1d1-3b41c55a4aemr39948083a91.0.1796196699583;
        Tue, 01 Dec 2026 23:31:39 -0800 (PST)
X-Received: by 2002:a17:90b:3d92:b0:3b3:b621:4026 with SMTP id 98e67ed59e1d1-3b41c55a4aemr39948037a91.0.1796196699085;
        Tue, 01 Dec 2026 23:31:39 -0800 (PST)
Received: from [10.217.216.99] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d639fdsm64401898a91.10.2026.12.01.23.31.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 23:31:38 -0800 (PST)
Message-ID: <2b4e34ea-96f3-432e-8296-21410d5cbee2@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 13:01:29 +0530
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
Subject: Re: [PATCH 3/8] clk: qcom: gcc-qcs615: Register set_hwmode_dev
 callback for USB, PCIe GDSCs
To: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-pci@vger.kernel.org
References: <20261127-usb-pcie-gdsc-suspend-v1-0-485a08ffdc6f@oss.qualcomm.com>
 <20261127-usb-pcie-gdsc-suspend-v1-3-485a08ffdc6f@oss.qualcomm.com>
Content-Language: en-US
From: Taniya Das <taniya.das@oss.qualcomm.com>
In-Reply-To: <20261127-usb-pcie-gdsc-suspend-v1-3-485a08ffdc6f@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: fRKhml1Ba0uLodu6LzuO9UgMs7-qRKoe
X-Proofpoint-ORIG-GUID: fRKhml1Ba0uLodu6LzuO9UgMs7-qRKoe
X-Authority-Analysis: v=2.4 cv=F5DC5ahN c=1 sm=1 tr=0 ts=6b0fc95c cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=KJZPgLzwd5gOjotcJNsA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyOSBTYWx0ZWRfXySxaoiljobFF
 +R/YQOAjo+AqxcHZAqJhVa7BSU33ALteWX5L07ZGwjgt3M5sBcPngwdRwBNI5tkyxPbP0IJ46Eg
 cU8zfKX8AsBoCUn5iDytGBLb9DVn11UTCFzhMEMwqGxhk3yStheB033DwVMihfzDLnXID1tCkUR
 csDlTSpCK0Supdm+wrMQWLqYUkan6kWRvfnoFJ4K3e1X+nzMdojtygGe5q4BIbDb5ma0fEkS2qr
 QtbStjfbRRh2GLOzKOEDzcPneekaKGdk7O0nJqViO8KujShqmBbCF0+wMzR52IY5CBIFPiIZWKv
 +esFynXObAaoozeWjhKMRBww7kTvWOJuWjm1IzSi70or44IvgRmhiStDFyJe2z8K6+tlLkzPZKt
 ayP/aE47UMbN2s33coCDn3sUP02BHdJmtuMTIjoS4FvGb1V0/dm0KoWhdyzklmJwKt91Os17OaQ
 JI4IkjYr1+vCD3e0WeQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyOSBTYWx0ZWRfX3m77x+IEFUX0
 wB6NwQAkFA1tgwwJQP9BRYBTNZ85nnFzYvA/VpJl7rVUQRP0Vmk8I9oKVeFI5V5Ha6ki63VxNjD
 ZdvjTF7VnPIUWctPDeaauJbG9kDoLC4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0
 phishscore=0 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020029



On 11/27/2026 12:27 AM, Jagadeesh Kona wrote:
> Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB & PCIe
> GDSCs to allow the USB & PCIe consumer drivers to keep the GDSC ON based on
> the requirement in USB host mode and PCIe non-D3 cold usecases.
> 
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
> ---
>  drivers/clk/qcom/gcc-qcs615.c | 3 +++
>  1 file changed, 3 insertions(+)

Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>

-- 
Thanks,
Taniya Das

