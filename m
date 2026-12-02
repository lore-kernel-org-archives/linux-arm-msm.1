Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796196640;
	b=Au2OhmsmY2mESZkDbLCrXTcCIZFXKMwaP6p3GdK9ENPGj36ylBlri+Sv2l00eBo1xci+
	 IDC2mr/XhO80ldfwhEW8S8wpNqOP/XG46B2c+hM42FpSIPxnbIOzLnUuRvKB1ptA815Tf
	 syNO2JW2rb/FCI0dMWHI23OgHqzTKDUN64b25f8kYP91+mIiizjmKt6I3lZzWs6E3Uh1X
	 FIeKmI/6VLUw25QPwM0y6CFE0qTGIH5KFZ6uL2GZUVkjOYWhIes/4afRPYj9jfBSGZAMl
	 5Ru3jEfxhtRFAOwYH76Hmyn6QbYNcEVhTDWzi66TK8Jd7s6AFZdfrFoQClLkiksy3cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196640;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=smhvkvrsGJxBkfhxJVqWDlaNFQ8b6WeGls/qAhDIFOQ=;
	b=fhEeNadMo6hs+xAi3RkeXLj9izJC8wr9fIyGtEDIDG66AkdnGIjjxJ57wAogApKIJamh
	 jO2ef/qKZHNBPN6S202SKcjNcAVg7xKWf6aYk1kq3hcA/ubBe03xOmVHEI1udG4OwmSr7
	 6hekbRLXaLiQLvDPjtfrWoLoEl0mDMrqCTpea+youLqmmmZAYa55T3GRH0jD8V2VeGRxU
	 WBFfxP7PatA7S/vdFGTErX4/CDowF2ROhfbWEtXkkMMTA6EKPLYCs4D0yXAhmllDMIfwR
	 RhJPsjHZOd2SlCbZPIvqKFjEMmN6B01FKAP4VCfAbWMo9b/G4d1YyPvFBihspJhinLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="DH7SqDT/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fPwL4kLH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AE86606A32A
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 07:30:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AE86606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DH7SqDT/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fPwL4kLH
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p8pH018820
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 07:30:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	smhvkvrsGJxBkfhxJVqWDlaNFQ8b6WeGls/qAhDIFOQ=; b=DH7SqDT/6dC2mG6V
	gK8l5HsX31xk8vSvRKRpRqUWVHcKqzYbGpt/fM3mrfsWIv3OIDvb+GCzOkacrJ7E
	fq7K6W2/dvws/vJDIH2szPBpPOgw9Od2iGKi+M+NcWarlntlKJ/76rvTMlKZPy3z
	T25mzA9cS1dyw5qNB2IsonfCwGfREXCyHshLzSl3CFmf6XlmGd6WR9qmBqAjkT+d
	HKjm/9RUaYRmHsk50NLcMU12v/nIFjTBCwYZrVFa8b9U1BA5nsz8hsZlAMVkY5cq
	r83d6ZfzRgXWDAG8ts2xSopTTGSFJI8g44C3sBgR7vBeDO5m26qNBQkTuJsOrVlp
	LjSt3Q==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k0a9r9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 07:30:38 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-89e05d31e54so9128001b3a.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 23:30:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796196637; x=1796801437; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=smhvkvrsGJxBkfhxJVqWDlaNFQ8b6WeGls/qAhDIFOQ=;
        b=fPwL4kLHNmakNI6Fc7/Y3jrtn0aIDCRJExZQKbrQUMPOAuB6DWLLM42HdRCtV0TiEY
         uHz5pReTmaZNg2yqYc4hThXTRTlwMfZMPS8y1cg30xcCTsNRyzCnsITlXhw9qdfuVyqr
         YeflgKDsOEwuuz+uZP96s+7mvcva4nF46abV0ViwPUdosYBgK4GUbyBk33womlhLRfVW
         zJAbUF6zwWaMKyZFTMvlXXpfLfeUTke0sOiP1Vd6Y8qYXayt5YC8TNBkL37MIIZ7eQHd
         4ZrZD69CizC8K4V/ay9p5bQi5bkuQoKBitv4rQ8GS8dpfpZZezVzAQfLmCdADQoof906
         ZJJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796196637; x=1796801437;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=smhvkvrsGJxBkfhxJVqWDlaNFQ8b6WeGls/qAhDIFOQ=;
        b=EfjompOc32WfLL25NZx9bfKUhhzCe46XkeQUJaskDtW7YIwvHkDyXlr5HYcuLQgj5W
         35EuuBipdlHOE8lQHLZ4jhxnIEmjX57UqYprQIo5N2hVaoH4P6bP0q+YkashLfUAI9I0
         TwvZ/yw/I2l+PaMY/zW8/Vxwf0b/HjHzBFMSRJ9fuUrIRvmcbrWHq1ufDkZQLWo6FnKZ
         5Yq1b63sWaRZtYZPow/qRgA3HFqOtUgHNGp3l6iquylx1RfauR1NTJZl/10vxuladB/O
         csoOxXBWXRgUtH7l/JEYI8bIMQ6SWPbbJ2wDULtUlBp3hmMqHR/LEMASwe7Fp2v5e+2K
         +nig==
X-Forwarded-Encrypted: i=1; AL+hErHMICRSSBsjP7weDVoaF6dvd4OVfyGWWf/RJGm3nDFXg8Ne9IlILWWgoQHOD+5V0Y4/VTyEShB/Sdtgx8ZL@vger.kernel.org
X-Gm-Message-State: APuU4Z+XDeqwhRQK32UsT8SoQ3+21AnrzfkVCXjEA84vQXOL5egu91tn
	j2wijvUKSy8pvt3W4FFVc8IEpMMkdLYDDZh3Vpj9Jw2hMlJSrn5rtp/C43/f8Q65CMHn0gr70Yk
	hxaU4wfg8O1amQ9bfB3isoEUt8ciyOG8vg3qGfZ/7WyH2CZGin+L/SUbcZFKmfpjAYjbE
X-Gm-Gg: AZFdTZdBErZ26T4saXDPKk/VERkWf6EDkAt8AmUU1I/nYGWAiMz9jOT3NMYDy5zGR4F
	PYV7Mx1KoOQC1N54/0b+STxFKjjRH4Uyoh6PNVUbmBWYIZQeKmyAuVLntFxjnfobs3ITiPFmGGI
	Rca9WXoqd/lCoOs1xtIVKqXIPC8yDYFaDJpc4TLv67bNlslsi2ZKnnw+OghPEbyWc1oTR6jyssJ
	L+aB1UfK71KQUkRK5CVQwW6Q7oCNeFraC4T0KyBeeJwjtsuugKnaXulvIfmtWHQfQcamSRP9DgM
	s++Fpfzqmjt0tsfmNjOd9EFvheFuYa5oyZkF9ulCXxh6GRSnc/r2R2L76dWfpqPXxT1t5lqxedU
	00ub6kpUxQxvqLF460YI+Ur/bkzDsDv7Lzg1BLeK598laYr1PDwMb/NuvuQccUEkdScNWowekPg
	==
X-Received: by 2002:a05:6a00:1d93:b0:89a:5:92c1 with SMTP id d2e1a72fcca58-8c87d51b324mr35037051b3a.56.1796196637231;
        Tue, 01 Dec 2026 23:30:37 -0800 (PST)
X-Received: by 2002:a05:6a00:1d93:b0:89a:5:92c1 with SMTP id d2e1a72fcca58-8c87d51b324mr35037020b3a.56.1796196636791;
        Tue, 01 Dec 2026 23:30:36 -0800 (PST)
Received: from [10.217.216.99] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8cc4eb26293sm17740206b3a.16.2026.12.01.23.30.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 23:30:36 -0800 (PST)
Message-ID: <cb1aef10-41fc-4d5c-96b8-6c4738bce194@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 13:00:27 +0530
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
Subject: Re: [PATCH 1/8] clk: qcom: gdsc: Use GenPD hwmode to keep GDSC
 enabled across suspend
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
 <20261127-usb-pcie-gdsc-suspend-v1-1-485a08ffdc6f@oss.qualcomm.com>
Content-Language: en-US
From: Taniya Das <taniya.das@oss.qualcomm.com>
In-Reply-To: <20261127-usb-pcie-gdsc-suspend-v1-1-485a08ffdc6f@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyOSBTYWx0ZWRfX2n6MXN6cuKLS
 NVaRwDXKxH21+tR/Puzxz8/xh7E2YrVtI9BnHbbgp19cenAp69QbA8Si9Q5vfcJ15AvhquTYtqy
 S8ClKGPzwWjSfrxvhPLzsmyg+d/lRdmSuaDaA9d6HQphBr4sLI8DejE9BmS/eIKskG265C+i60U
 P7TShbWnEhzosBrDDjAj+/klrsH4s+mGZG9P0gCCRmmr4M0yqd2PNhHg5Rq7Urt7QTaxYDtiDar
 FLo9rYR6x+UNiE8HsIkjMlH+ARY5DDizJpta5zCPQHHlbRQBdvM0u/DCBHcoKKCslDrqacSKi1I
 BsRKEUa49O45S60k9ap33hYbB9dAxWQrZ1zICCycIAZS2yGDERvgLRkD2NbUcAx4oU1qhEeFfWF
 e+vo13z67QRcwCQLlMj5Se93cX6Vg7fsa/MIJtBvo0eKfY/o5JfjKmCgA0/Tye7iQ6bIgYbJ8Lj
 aKY0wccKHV8a6Nvz1LQ==
X-Proofpoint-GUID: _ftEOc-ECgupLtnUf2IQ0eyGO_lvUvZR
X-Proofpoint-ORIG-GUID: _ftEOc-ECgupLtnUf2IQ0eyGO_lvUvZR
X-Authority-Analysis: v=2.4 cv=I+Tw19gg c=1 sm=1 tr=0 ts=6b0fc91e cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=MjB6iF4OtMoVdDMQ9_EA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyOSBTYWx0ZWRfXxFLaAeg5O9Ev
 h1D8tmUFx2/DoWhTF+EA4mf5A3zy/SK1TfZP4Cj3v+50AKShhEB7APiFztIStBI8pgepYWk9UUY
 t7yQClJqYWyjK3SLKD4V616RtGKG/FY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020029



On 11/27/2026 12:27 AM, Jagadeesh Kona wrote:
> USB and PCIe GDSCs need to remain enabled across system suspend for
> certain use cases, such as USB host mode and PCIe non-D3cold. These
> GDSCs currently use PWRSTS_RET_ON, which keeps them enabled after
> their first enable even when consumers no longer require them.
> 
> These GDSCs have a HW mechanism to stay enabled during suspend while
> allowing the parent voltage rails to turn off, with HW handling the
> parent transition to active voltage rails. Use the existing GenPD
> hwmode interface to let consumers dynamically request this behavior
> only when required, and clear it once no longer needed, allowing the
> GDSC to be powered off when unused.
> 
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
> ---
>  drivers/clk/qcom/gdsc.c | 21 +++++++++++++++++++++
>  drivers/clk/qcom/gdsc.h |  2 ++
>  2 files changed, 23 insertions(+)

Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>

-- 
Thanks,
Taniya Das

