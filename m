Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828109;
	b=HPivI7e2aKOy1OFRZUES6qNQTBrFvbQ3Zs/6CvXEgASAJ6D4qt5aE3EVZpC54IU1jyvM
	 5yP4EjSOhFgOg1Aj/bkSGQozsWkxCsYNSsQBi4/biwG5wZvIy/rAMcQDJ3xL9hPi1ZrlD
	 TtIcgfoc82NKJWX10VtMvD2FQqxh0rm5YNLIjzi21Lh+TkwpjGEdSTA/S74C4oy72mxnn
	 CjIWoxcQIjRF0JXk82UAjAxajdY3g/OBm1H3jcWAeYZuiHSCdppoPtUb5vkv6lb7zJZf3
	 VPqY5VUMMnBVJiVMCaBlX31/aSQkECRemLjqaRnJSnUU64o0h9SD0EU+6qEsd29HbXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828109;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Kn9ItMNntkT0Bz8yYyXgUJ7j03cmWf9J7HW2x8IqTsU=;
	b=kfdHskm/GiN719gVB2tCbhgCt8Fx8/kkkGdeHGajtBjsh4kQiutKlLvIUOQaEM8pLw0S
	 7Vj8UeQQW2MgeRxsJ4wDgJ4gmvw9AxLfVKjM4Yqhln/ghcsw28/b/TWxN0wP/zH7Or8Cb
	 YsQnWuyRs3ADaFzpLN3s5HkwLXmVwZwevw71YS78APprlBYVP+oMXYWEUD9aWULhsq/FF
	 RRN+0YJ8/Q+IiMztxRW9jOZYiTTZa3ZeNWy03TGvaiHoCRIe7LEAYEDOTiDkDj5gdaEKg
	 NwiLu9gT8C7JVPR0pFWGWuVUdE90jvt15k62KXQkTufhGA68a/YCBc8EV1PH31BlZhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ERRw7DZr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gcmuTaHH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFFB0606AB85
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 14:55:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFFB0606AB85
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ERRw7DZr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gcmuTaHH
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9EdoGn1658501
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 14:55:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Kn9ItMNntkT0Bz8yYyXgUJ7j03cmWf9J7HW2x8IqTsU=; b=ERRw7DZrIWuuSJNR
	UgY0e9Vi36M3a0MvOGryI6JueCNk4ME1Uks8zKN1loXJlD268ZiQuDLIQ4sDegHC
	8xnl1DtDBXmhKqSPNERNx4UnAJYcMwAGlJZfiR9kLhPvHb9a34EXWs6QmpVZkQO3
	f0YAUbksyghkWCwtlUH2EmUElygecuy6sOYR92vEdZTFEtk1SXvgbTfC02fiu+kS
	2Pxytt9dMQjpVMWDGAzSWPFWexITjlzvM6KN0pslNRR7Qp4x7i8SMbZRtNzITsvg
	N4h/JfWPGd9Q4KW5wef8BkVYla4UPf6ASpG4knj1NNM3aZzh4m29aY70YT9lj/qW
	gaKodQ==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8xv829g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 14:55:07 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f04d6b4736so35242e0c.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 06:55:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796828106; x=1797432906; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kn9ItMNntkT0Bz8yYyXgUJ7j03cmWf9J7HW2x8IqTsU=;
        b=gcmuTaHHyzvLCuWIqtXk5t/9kojRRKdgvhUXquBkp3TMkGBBaCEubybtTn6HxA2Wan
         jJFqKSb8vCCB50OosPZzofyehUZRnTR4fy/rXS/lwhfywXrvU9MHY9VNnwHlLAhIqgON
         JbHzkEMilWb6xzQb+ljrSCEpVn/Z3a7keJ5/SA8RV2NBf2B1dFJdBrX/YSGemlrkqXsV
         MEqx2NQZXIbT/dAzxBw1EpVKxPJwGX4TDhMYslCzJVRj0O0eH5aPgK0ukZh0NPgkO4aX
         c4W0pHkcSTVqDeo+btVBPAxvGhC6HbcPX5byRI5h1pSJWoT+D59fQrPhflm0FD4wNFDt
         mUNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828106; x=1797432906;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kn9ItMNntkT0Bz8yYyXgUJ7j03cmWf9J7HW2x8IqTsU=;
        b=x125FLkCm+zRuAN0qWqgZIVyJg0Iz8B8vcKRyhKsnrxxysw4iUXEELBr7MNmOom95I
         ng2L+tS01eAxsjNaKf5RtDkDsWQdBkPnn/NGx35fshS0RMKG87REK2nlJdfxfF8WaT2f
         WUUO0K+p+80lIqe8gPD7yRRPi267t+UoTSCAwo2uWiA1YbuSkq8YKi9SKlh65wj29wY/
         NYJsIy02o7xrJzbyj61akNmPYH7bYkbHWI2u4jFoOtWeAhFbsPhKJrMxB80Rtbpkt3Sd
         w0u2DwUTGVPLo1R4Oo9RDnzqxRbAgp21jVc06UCnc2/X8etUXiWjtVb+Ze7hx5EQJeuj
         zlhA==
X-Gm-Message-State: AB4q+uESdC+IgaFcRlI9LPjFntMCbuK+UoiC4rfhrZ6375luhC5OREMb
	76+kH6eEbdR8DWQcdUR4D1EWgduVFmUYPhkswbQhVDb80Yd6a4SW7UY5vM2Qot5j9GS9kdy/vZF
	8yFFxaWATglbKSHNFfNtHQUeOyZGjXOswpdnOu8ydn7MVrxYSQzVVC2ZNDrkjI/bZphgf
X-Gm-Gg: AZFdTZfO5yVKV6AXBYj15gHSQdfWvC960mzDqM7w0/lFA5F33zrEfVvWmAU+O55O7AH
	Qe45bNRhXJxw+MyTx4YX7/fpUehMspeA2V4x4M9DgIHdKdq32F8BAmGKM0sOD+3XzVwjDHrTghc
	z2Qr/j/3XxLC4tKrACKMYL8pbVUtCJiwa8tnZdv8hMRSSykbhg1JADaXy/d2JpAW8A1tUrG5CUb
	t0PCuf4amBdfrpwrIm08D3GkwcDKtMfwaOxNF+0LGT4ljtk65oZYAXknpcvHyUh5HIxoC1UM/MG
	dXFAZdi5s0TsFxrCEKvvnmMMvMSZ4wvT2k1+DrKXlzNlEDcylPbFK8+ZMgWLecD76VGI2iDSQXW
	/h6of+2zBKec447rd2ZBl45mK5hWKwcQtcTYYkHtm4Wz0zzOq/HvllOsimFrT8V3eqdJStQ==
X-Received: by 2002:a05:6122:a5cd:20b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5f056694e8fmr691634e0c.5.1796828106102;
        Wed, 09 Dec 2026 06:55:06 -0800 (PST)
X-Received: by 2002:a05:6122:a5cd:20b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5f056694e8fmr691601e0c.5.1796828105592;
        Wed, 09 Dec 2026 06:55:05 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c52d36sm86163966b.61.2026.12.09.06.55.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:55:04 -0800 (PST)
Message-ID: <89f7eba2-4f4d-4f8c-a83d-c8eea8634282@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 15:55:02 +0100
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
Subject: Re: [PATCH v1 1/2] arm64: dts: qcom: lemans-evk-qep170: Add PCIe
 switch iommu-map overlay
To: Abhishek Reddy Sudugu <abhishek.sudugu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261205072807.4076019-1-abhishek.sudugu@oss.qualcomm.com>
 <20261205072807.4076019-2-abhishek.sudugu@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261205072807.4076019-2-abhishek.sudugu@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfX+s4t9u7zBaW4
 9NEqB70ZEuuqMxxQ4sKGGpHiu6nonqNmq4tDViE0UsdcZFWinX/DkIDjiIPFQpzrFY7c2NMsN6L
 xnBZq+snDKrHyge6fO0bObUpaPh5Tws=
X-Proofpoint-ORIG-GUID: ed7vjsKFqTv47QadIglUX57n_1gN3kE8
X-Authority-Analysis: v=2.4 cv=Is6L47/g c=1 sm=1 tr=0 ts=6b196bcb cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=v1EiV17kevOyZdCgNZsA:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-GUID: ed7vjsKFqTv47QadIglUX57n_1gN3kE8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfXxfKfLY+zMOPM
 bMyr9HDy3LghWDY39gU7Oxka7SS6MveibdNAP7cwCPZU5GCxTeA2kOagUCQRQfBNXL4jbCqIFuH
 40hnEtyu/Yuw59U9A2qL25B3+/HSrG6x9CDoBaKlQ9MlUyUBAxyGOlOMgGWs2zbqJJHwXSHQrPN
 dMYhH9i/89JqEGglrcmx8ecI3h2y4Ss0gIJY3dvYeURwfbmveFXuXOOj+oRnn/0YNuE+DUMb7EI
 8aPZOAdVYLaY7cT0Pp/JEjlUCjS+n1UiF2zKgxTWS10Mu9IFOqJvGaDmprp/qBz+DVGD8zb8sjx
 fZHjA0p/09cZLXB1lAj8X9nm6EZlxmXD73s7VA58EQjbx5a3O/EchH5l4BbbgPKJTCH/hh4JNNz
 DbSqqTfUEYYsccr+k2vN3JCXwBB7Dhz0LKhY7kFgRe6z6y2ayMi3M4GhYTEI073CVpCrVyUM4At
 /9fcM4/H74X1ZgHiSEQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 spamscore=0 suspectscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090056

On 12/5/26 8:28 AM, Abhishek Reddy Sudugu wrote:
> The QPE170 is an IO expander add-on board that connects to the
> Lemans EVK via the PCIe1 interface. It integrates a PCIe switch
> with the following downstream ports:
> 
>   - 1st DSP is routed to a PCIe Gen4 x4 expansion slot.
>   - 2nd DSP is routed to PCIe Gen3 x4/SATA 3.3 x4 lanes.
>   - 3rd DSP is routed to an NVMe M.2 slot.
>   - 4th DSP is connected to the on-chip xHCI USB controller,
>     which drives USB 3.2 Gen2 Type-A and Type-C ports.
>   - 5th DSP is connected to the on-chip AHCI SATA controller,
>     which drives the SATA 3.3 ports.
> 
> Add an overlay to configure the iommu-map for all devices visible
> through the switch, assigning each a unique SMMU stream ID
> (0x0080-0x008b) to enforce DMA isolation per device.
> 
> Signed-off-by: Abhishek Reddy Sudugu <abhishek.sudugu@oss.qualcomm.com>
> ---

[...]

> +&pcie1 {
> +	iommu-map = <0x0 &pcie_smmu 0x0080 0x0 0x1>,
> +		    <0x100 &pcie_smmu 0x0081 0x0 0x1>,
> +		    <0x200 &pcie_smmu 0x0082 0x0 0x1>,
> +		    <0x220 &pcie_smmu 0x0083 0x0 0x1>,
> +		    <0x240 &pcie_smmu 0x0084 0x0 0x1>,
> +		    <0x260 &pcie_smmu 0x0085 0x0 0x1>,
> +		    <0x268 &pcie_smmu 0x0086 0x0 0x1>,
> +		    <0x300 &pcie_smmu 0x0087 0x0 0x1>,
> +		    <0x400 &pcie_smmu 0x0088 0x0 0x1>,
> +		    <0x500 &pcie_smmu 0x0089 0x0 0x1>,
> +		    <0x600 &pcie_smmu 0x008a 0x0 0x1>,
> +		    <0x700 &pcie_smmu 0x008b 0x0 0x1>;

I don't think it'd hurt to just keep these in lemans-evk with
a comment like

/* Optional QEP170 PCIe switch */

above it

worst case scenario these go unused and best case we get less
software mess..

Konrad
