Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796196677;
	b=dOnbHtYLUX3WVkjAMMbQR4ED06pcVFOH9OiGNf2aY5fIIrp+FJFLERpayxiQ9ct5I3sB
	 9hhi7OXKrrnFyCZSru3NeVvN+UHfkMG0/K2V6TvQJtyXRo8ELvPpA0E+6G0IwQ6/rVkwo
	 saE1SfgqP1s1POr38ksVQjS1gP7+jZFYfuPnpCC5CEyFCDIrm2jL2xZeWxaSRwjlWpED8
	 dIvhyC455VIH1rPYc5rbQh70iO9KiCQRxk3IB6XHZ6GTP9DH2B2G3N4YafJuSHJQ+3T6Y
	 2eQVl176/HHwxnlS3Sp40VOBupf48BWleSIeGmw6U8t9wrx7RRJn+LwVPiyE8xvTqxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196677;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3yfZl+VyC4K0TJmEi3IqsD4l+hjq3Rxg+fvJ9sVp6io=;
	b=reKHfZvNyXzQJbB1N3M+mzFEg1fFvcy9dpj3OGfZdee+xp7u5YqCmCwzNtMv4bk6uL3p
	 kmQjC1YZHcs51HgGV9yQyU/SNWwzENBiT57Pn2haYcWcvMb8YRaH6DtzaCIFWURUexqI6
	 QEn9K30kjiSTX2z2nEpCX0zYt/0Pxfg2V6FMU3sewb2nEzN9Gl1wbJJvusni5isJy8PuN
	 yEKYlS1xIm6O3JuVe5Y4iwgUnru4glt3pNOXEtpSseSUWpgdgXk2OIQodXdFtayBK2hoX
	 oh2OV/JFCGjO4eV2DHhajPEQ+iD6kzDj2e+/tBwGPBhZPxqI+J7Tgqrij84279H3/og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RzFnsW95;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ls1D5kxD;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F5C0606A327
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 07:31:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F5C0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RzFnsW95;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ls1D5kxD
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pBMo3684840
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 07:31:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3yfZl+VyC4K0TJmEi3IqsD4l+hjq3Rxg+fvJ9sVp6io=; b=RzFnsW95R0Q9yZ42
	T2clCEKOfH/X0o7rDe/wrwn4IX6f5YC0m4kahn5Bf4nUd7S+pvu3yILYCdYgOjh8
	CFhB85gGmsdpxgQ09V6+Nl/Pzo8kxgd3wWmJsCqODd/CUM7vmQqezw+o+zvfHJ5D
	BY0m3/PeML//tASfNGKiHjdBHgwEewsY3U7OTpUhoG3aQ22b3M/YYQqp5t2CbYRJ
	YR27VJa9zxpVpr49Y+K9r33EFBr8BWgfyiTc+TmpMLL4JSpktRN6C1fWdTgzper8
	8aeJ+5ba5cNp3AFm6X7T2zrkmoVCvN/8B3AR4hq09wqecGAguhuWron+oeV8bGhT
	KMcIdQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k1abqp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 07:31:15 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f022026e60so137883415ad.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 23:31:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796196674; x=1796801474; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3yfZl+VyC4K0TJmEi3IqsD4l+hjq3Rxg+fvJ9sVp6io=;
        b=Ls1D5kxDUH6t/A9GQk+IWO28DqkAcVrpnsTN/62eIfsBNocT+CJlpcFMl77G8/sKOV
         bT3urM8zLVz3lu/B1Sh9bzfHxs3PfjBybTEzjg23/icW11+rt6bapAvutA4ESST9SeSv
         83/kwLS5H464KoD8xEtGlb3ef32qgUAFf7lvBQcHOLngoGxeW6VjTg2d23DcHDxpHeZz
         PbVApcXE6S7PAYDaBxZMNAlUUfrEj31ebQ1DG/yQQ9+IYgrwSBj0y/7aqvGuxHp6s2LJ
         1epg39JS7GYn1nMctX3hShbN6fA6/Ljh+lo11jAW34FZCX5FNcMC+WNdEKV1L8o4/ebF
         JesA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796196674; x=1796801474;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3yfZl+VyC4K0TJmEi3IqsD4l+hjq3Rxg+fvJ9sVp6io=;
        b=0BasmA0ccUkCkM01hKuiJUY+X/17giA8k2npwIO7ofumzgtxA742RDWoSo3rgTLpsd
         B7vvx96YkVDMnih+95rtQr2flLNK2xRleVguxSB/6UX9Ch17BOsAOI3sSQIJ5NG+H+G+
         wv4ATLQY5kdObPYt3w0ocBl2hWydq7AKZ79zBTp4pWC5V/Zysq2KzzM4xf2aEywq2xNV
         +YcneRaJMmsfwekqPBcmDdmPF3mJE7GdSOAf1zqSdNFKyPFL/T0kzqiFEY7LsxSluoHc
         BEZoPeRDkGyLHjzrlaXjUyoKLURodK/ZGIZRDMXNSSW0F/vlLIz8JZ1ALvjk3Zy72xSE
         KAOA==
X-Forwarded-Encrypted: i=1; AL+hErFtw696U0j3u9Ox5dE+H/thhs/fAaohGVOZ6YmgjCSvsxOni8Xw4Jbm9iv5nw8ldG/SD6fPKreq92qlygza@vger.kernel.org
X-Gm-Message-State: APuU4Z+4ca8jzOsliswMqYFhrUV4ql/lddSp8P4Ecvo9wy62leWTK2cn
	xJZA+5xuEraE1ocEdoudkNxT/VATZAsuV27ykp6f84h3Uag0uLBc2VChM3TdDGSrbBodSPbYEe1
	thgVFbuIApejSAzYyxMiL4/GnHIiPhpEYhATL8jTzxlhOX2TzBRMw+CLGmmR/w9RsXrfW
X-Gm-Gg: AZFdTZfJEprmEssmrnYRg64M1AuBumMrBMjzaIoDCXY9DnQcnPgt/jW8Nbzfxc/Wq3+
	TPDtucZ2FhiTs3/ip/Wuakvk5CBXXwszz7zZvxnX4toNEnoZR028giVJ5A5YvFtjJ5kfltMBV11
	pAb+475NKEg5hL0ZAjQiS3qwmes1A/QnVVSm8LZqYcwIGKu/n4WrmDrBFsxrg1CXjbmaSyU9JII
	RvI3U5Dv1kk2Iu4TjQxuhtE2vPwrfwbmvob7SB3ovJPCXuSP15M0Fx6t40Y4X8h86sFv8YWXjmU
	juz/iQZWWGGqwTJG3vzvv3USfnK0OIh4tjKurhrZxYPt8Pkcr0ybnTzXI3jCYj1bATqCMCTOnpS
	5MMiw3VqJ71jFeoZSjIVfhQwzZ1VUEU7h3z5wnVOCuLfIpJMkygDqd9pFlNC+EVBqU0nDgAeKZQ
	==
X-Received: by 2002:a17:902:d2c7:b0:2f1:6bf0:af1f with SMTP id d9443c01a7336-2f16bf0b11emr34595495ad.12.1796196674344;
        Tue, 01 Dec 2026 23:31:14 -0800 (PST)
X-Received: by 2002:a17:902:d2c7:b0:2f1:6bf0:af1f with SMTP id d9443c01a7336-2f16bf0b11emr34595215ad.12.1796196673889;
        Tue, 01 Dec 2026 23:31:13 -0800 (PST)
Received: from [10.217.216.99] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0c1430b9bsm139476345ad.0.2026.12.01.23.31.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 23:31:13 -0800 (PST)
Message-ID: <c5c97731-4ee4-4f54-bb99-8fcf055ed30e@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 13:01:05 +0530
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
Subject: Re: [PATCH 2/8] clk: qcom: gcc-glymur: Register set_hwmode_dev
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
 <20261127-usb-pcie-gdsc-suspend-v1-2-485a08ffdc6f@oss.qualcomm.com>
Content-Language: en-US
From: Taniya Das <taniya.das@oss.qualcomm.com>
In-Reply-To: <20261127-usb-pcie-gdsc-suspend-v1-2-485a08ffdc6f@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: qI9qFjEGpzHinFgZcEwGLIacCifUuwoz
X-Proofpoint-ORIG-GUID: qI9qFjEGpzHinFgZcEwGLIacCifUuwoz
X-Authority-Analysis: v=2.4 cv=F5DC5ahN c=1 sm=1 tr=0 ts=6b0fc943 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=KJZPgLzwd5gOjotcJNsA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyOSBTYWx0ZWRfX2YqS0lQE9V/2
 OLtL1WJGWS2fRdS7TfMVD2+7OBxL2vMEVh3FBDVq/UBm14SFsfMXO/q87E5pcyYIML6L0tKN3co
 Z6lmfxDSlqw7OK/fHFY35JGRdUHbr4dZ1FtMvqqYnCP848ZcOwlqsA2pVPtU5a0j6q/6w7F2weS
 Gx2eqgxH6JqOGVeg7eBYd3o/1D5v8YYAshoG+HtSD7wih5+lSArOHKeDnZbft1jUOyVD4yH5f0t
 I3fA6c4hwH0JIGXSFNsz7EJUG7audCmTNF9A6+60P5uOFRE8MYFMFkPORNkNpQKdUneQB8x1YrD
 +RVl81tZvtcAyE+TfV2UoNbtcC04jCEP9MZwj9CS1q+i78wLUGWj9fEdVnMCEbPgMBr7d5hVc9N
 s6rpCLwoDvyGS2RdxE6rW6e/uEe8nUV/ohnpzDwZqh+E4kCYEQFtuj30eO5qbmT1Kf7PLOWYqUZ
 O3Z5B9WCu4St30JvFIA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyOSBTYWx0ZWRfX5xtHmeYaGwgo
 6An7xl4wZIxCS2JfZmk3Ujgz1xPcQLPXm5gpOwSitpxfEVoStAVLB01I3cDL3tLi3eK6zht/rkz
 v4K8pRX3ZHngZ8mf7fFdBU3qDxVO7k0=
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
> the requirement in USB host mode and PCIe non-D3 cold usecases. Also drop
> the PWRSTS_RET_ON flag for USB GDSC's.
> 
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
> ---
>  drivers/clk/qcom/gcc-glymur.c | 46 +++++++++++++++++++++++++++++++++----------
>  1 file changed, 36 insertions(+), 10 deletions(-)

Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>

-- 
Thanks,
Taniya Das

