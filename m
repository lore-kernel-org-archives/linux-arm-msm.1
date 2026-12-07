Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647259;
	b=VbjtMH+1MB9dyzFA7c5I2GNBbESmouU9omQdO3TP78sEHoFfQSHk4Ggge/KWbpn400Ui
	 e7yITzKgXG7/ebiD4xFUGG/7MYTY6K333aG4GdLeqhPUJalrXS4DE2tlUpK3e6FBj30qm
	 TRHPpErpfby4xQeUfLjQ1p0Gxj0LCQ2tH2Jzw35aGpXLn7V46cW0yzbkRe/w4Po5LhBi4
	 /nYpEzkL0xDtIVoHZphIENk8A2BLTdPF8HwGJs9Xw+kjztZFJkDIKTqyV/uAgUywECgu2
	 XMBfSaR0JSI69QJmOqnn0O/+3jy1LEABt11X82GYJjL7VOEEIw2p37Xxjjjpl29//6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647259;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NfzB1o6jDNPS2wscCqLKBczJUKrXhxfDYEefWttwQDk=;
	b=ziyuJPlG8WMbVL373lN28fdYJiZVei60wWd3OplzyZOPK58apd2i0igRMgp347nWENc8
	 y0s/mu5c1QGYdBoM9lrL4MdVrdsuLbYI3qs+AuMd1HiiKT3HXvsQlZWa4CzH0SUwO5cZn
	 5ny1vMfDpQZUR78wizTCF2EC2+s9+zq1zcRkih/Q+xhrjwJIutV6FIqFh8FMXzMUQQLiP
	 bUgCLorm23lUCTB514Lg1qEGb1hjs9VOeRBu0WsS3O6bRMpTwFfh21iOBtKxARR8P9Kn9
	 VG4Pa6g+ORm6C2rgAMdXW5LqExAC5ts0vIaZGI5piRiujWXBnLWBhSxUfTAILtvRYwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="L1U/ZXHZ";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AyG+O4By;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D35B606A322
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 12:40:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D35B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L1U/ZXHZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AyG+O4By
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7ArkVi3839717
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 12:40:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NfzB1o6jDNPS2wscCqLKBczJUKrXhxfDYEefWttwQDk=; b=L1U/ZXHZj/himbI2
	DnkGVO6/MFxc6S8rEE9bcZgEsSONMdjJztUfGvPBUd75LV8MCG7/DFe7Of6qVbvY
	1/4F7584uxzz4BD15JwqHkT65R3BHePR8epyr62ZDy86wasZ2wCHgZRjEZxMIa6o
	X3YdvTUf1x2eP90uyIn2RVdh9lyxPJ3iKn3Hi8CYNefsEVOcKz5EWK9rqs9L9R6r
	2O40T4R0P6gVNrzbRAV3vMh9boivXi6ArLAUz5LQRCRxSKKdWdAuCFguyS9jrssf
	1AgfVtI4fVMxDXtEKigKje2lb7V8l7lKsI2+qiR1RLn3OEfk9NRxDEMIRiM6MZDk
	LBcRaA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduew8cd4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 12:40:58 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5360b8cf8f5so6007461cf.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 04:40:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796647257; x=1797252057; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NfzB1o6jDNPS2wscCqLKBczJUKrXhxfDYEefWttwQDk=;
        b=AyG+O4ByHlB/qNIqbXkYkZz+GgU5bHy16XRO/GkwCcp9fCrN8dfkecmg56h1vvNLau
         MaNaz8/L/C5cHV7R9eeQxpQ8Uscs4IGeDWl91UNpfpGktW5QSeakrg3+QDqPzgfSH6ZO
         w8OPy+xizmvpodYOwlI/Aa3LvPlJvdHPc+Ygyv9O3uI0cDHEzrLw/NMFjZv/3ZbPrHC1
         N8XV0sJOjilACr6Stf+k5VyYp9+lc/XFdwupe95IsQUGkG4HpxhQsSFH1usi1daT6zFp
         s3KlZfp9DXnCgNhtj1sWNnZ0vsENVZgRJArfOAO5rKZyvdaDDE/R6JFtU2s3yHrvXqST
         O/xQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647257; x=1797252057;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NfzB1o6jDNPS2wscCqLKBczJUKrXhxfDYEefWttwQDk=;
        b=stunuKG206xL1/H3E23rkI1bym3WaYys3rkxrxMcfy3fZNNPX6KlFMlBa5QPNYv25p
         GLP90KWRWLjg49wcv9/VD4U3PMHFivJMgLsVITPkDrmLlHvNsHT7KccgIzLAnIVh5xJi
         x0NtI3zNQ9m8WpxVeiN2DHlNYdkno4/aeQNkLlwV31bGYck16/a3Gz5v7l2jal9dtJem
         rmOCuAiqlF9V9lvqL+A4bm+cBmKCKeLKI/5TCgLYfcopUCF2LpzesM73+PvG+aTg0Ktl
         Ei6DMlEnxq4GxlpjM9BhSoUNAVrloCBcuTQm0hd8jegvQCDb42Hx+Tt8sChc3nYbkQ87
         E+Rg==
X-Forwarded-Encrypted: i=1; AL+hErHydBar2WXmxeHsu8dXvg3/z+g+jRwh3x7FC4Fs3RT5jerbGDPWFxhn9jFU60cgfweTzfIFsLY07o3nhgcL@vger.kernel.org
X-Gm-Message-State: APuU4Z+R+4t5ChxAkAHn7agMeV8395qUjYxPgP5vnTgNIb4I8+3neEb1
	SqU9kDR9CnFBtwnLe84DOhBdjy0+yPgY7aa9a6/A4vlL/yUUbiFvgGKlkhFfKjqu83gmH4+T160
	nv7GwGiujB12gFcCWtUZsHvBdiBj2c/PEV5VcNWIbAY9VFe1Xjpt78Tqm3P2DY4MO3O5I
X-Gm-Gg: AZFdTZde5ol3tfn73pY2T+VBEb1ZXHZiGTJ3WTJrIPXEF2bZvk+POliutnrIdR+OKIz
	OqaFYpNMa1D279aXNNmFuzIbJk6dqjKyucWqoDnWDspkKU7MD1adDAgNvAAzHAK0AU0I5KARcVM
	zYV1xluY356h6cp2MxzZjBkz4bX1yf6cbo7tuGaW0jAOyF34THmmEWE8wnfGqZozI7+neMqqz76
	CgBG/WE1LW2pf7+E2nlo3FQv5ovTBQWl3aDw2j6YCGrxSdOkO1LxgTCiPkXG+eCUZgAgWpBhsNi
	FzMike7tE5ZpEhvxXu6l89QGLcKUQ5qxpJS3dR/Wh8N5y061T2k4alemtxqqoGm4SmOQEDAY43a
	fiaz0gOEdRunc8f7fBdNpjnjH6YjDesvKse3TSPthgMDqrdMI3YCX3DmJcrYFRxwWcd/ycQ==
X-Received: by 2002:a05:622a:a6d7:b0:55c:ce7f:400d with SMTP id d75a77b69052e-55e4629a6d9mr136798951cf.3.1796647257345;
        Mon, 07 Dec 2026 04:40:57 -0800 (PST)
X-Received: by 2002:a05:622a:a6d7:b0:55c:ce7f:400d with SMTP id d75a77b69052e-55e4629a6d9mr136798561cf.3.1796647256884;
        Mon, 07 Dec 2026 04:40:56 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0037ad28csm34091081fa.28.2026.12.07.04.40.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:40:56 -0800 (PST)
Message-ID: <37af4f85-5710-4bbb-bb91-7c97a3a5f457@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:40:53 +0100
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
Subject: Re: [PATCH 3/4] arm64: dts: qcom: Add Razer Edge 5G
To: me@fromdisposition.org, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261130-razer-edge-v1-0-7cc9274057ab@fromdisposition.org>
 <20261130-razer-edge-v1-3-7cc9274057ab@fromdisposition.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130-razer-edge-v1-3-7cc9274057ab@fromdisposition.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX1e7JFGpanmgC
 xT3fLoMgCU6yqUeaR3J9G9VuGWblUzMlEOHA0gY3Qj20OD+tsqgeR+I9oVOtanqqC6GsdwQemz+
 dduFOBJ19pKYMx/Lh5vArwL9egcRZtHeA9YVSbvHR+Zs8dEVOLnoOfRnmCAaIu5U8Y51HzdVu3M
 N4mSZjHxNuP6jSNTqNeKywTZnmvbkXhhfVv4g4tSXMGkWXj8CD3Paj6a8ge7udJnRmqnpzJJBUp
 bcbfc8n121Jas4bw7Xay90IVgCnDJUxbZCRzmmaidwo9pbWKPvEooLOkPGG+LXHxFF6Y1vJv2gW
 PGnhCjCASyR6xrkGYvnLPp9v8PxbwkW9Gt+vXX3hQ/JR0fwVWhUqMFuISvdVSwYPeoySSJufvhL
 H6aXibmWRVujfimsJ2CDtrdJuHTSKKGY1be3oZf7SfxIW+fwBBxO9stUchkXrKPAJsZ+PEr9xrB
 0SeEZJ/zDPbkSp00s5Q==
X-Proofpoint-ORIG-GUID: TyH4LCiY0Bs3dLeamthS7qTzkNeol1Jw
X-Proofpoint-GUID: TyH4LCiY0Bs3dLeamthS7qTzkNeol1Jw
X-Authority-Analysis: v=2.4 cv=EYhd0/mC c=1 sm=1 tr=0 ts=6b16a95a cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=Tt5JBQAfAAAA:8 a=-s-oYBwnygbMJL1DcsAA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22 a=kpHMOrJS8sLNr5ru0mYA:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfXxEsQmHoKrMCI
 YReYVVh5GwXmiTkVS61fPCPO93T4r4AHKxbrmuHWKgtGok2VnntLszjgJ7/uWEapwfvWQDMuiwW
 YFy8bMLpUTP5wES+4kKFb/OOvD3oQPY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 priorityscore=1501 adultscore=0 impostorscore=0
 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070040

On 11/30/26 6:59 AM, Demeter Barna via B4 Relay wrote:
> From: Demeter Barna <me@fromdisposition.org>
> 
> The Razer Edge 5G (codename nicole) is a handheld game console based on
> the Snapdragon G3x Gen 1 (SM8350), with a 6.8" 1080x2400 Visionox
> VTDR6130 AMOLED panel, a WCN6855 for Wi-Fi and Bluetooth and a Quectel
> RM510Q-GL 5G module on PCIe1.

[...]

> +#include "sm8350-razer-nicole.dtsi"
> +
> +/ {
> +	model = "Razer Edge 5G";
> +	compatible = "razer,nicole-5g", "qcom,sm8350";
> +
> +	thermal-zones {
> +		qtm-n-thermal {
> +			thermal-sensors = <&pmk8350_adc_tm 4>;
> +		};
> +
> +		qtm-w-thermal {
> +			thermal-sensors = <&pmk8350_adc_tm 3>;
> +		};
> +	};

Please only perform overrides via &label references

[...]




> +&pmk8350_rtc {
> +	nvmem-cells = <&rtc_offset>;
> +	nvmem-cell-names = "offset";
> +
> +	status = "okay";
> +};
> +
> +&pmk8350_sdam_2 {
> +	rtc_offset: rtc-offset@bc {
> +		reg = <0xbc 0x4>;
> +	};
> +};

Are you sure this is a free piece of SDAM that doesn't hold any other
important data?

[...]

> +&tlmm {
> +	gpio-reserved-ranges = <56 4>; /* QUP SE14, owned by the secure world */

Do we know if that's e.g. the fp scanner?

Konrad
