Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497522;
	b=27iqv130a/Ht6fC2HIPuq1biJlnP9Ih6fEfjoZfdvqBNgK7hetzMNfieSSuZij9teTXO
	 i2UcuvugJJMR2G2p4OCptWu9aBFK+AHDdB2g5DloOUQHUEy0iZ69LQRtk6qm3ehALALDk
	 c+E/EsHgauxwgPJ6mu+5YDSjLdTJ38QdX+lgXMyHtw0eBhQr2oJIAQKkqlkCNa54/jeNx
	 g2WbrCURmJn0QH+B9kLZ3VKg6hrRYBlSnWo4Y2409YgfEuSyEixQEU5s7u2YsItdeFOkx
	 LaeCXa3DRaJvQuiRhJs9YeDd/eHuvk+z0NwobOhL9XtloYtYFBlh+tI1z+gsd1b0yaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497522;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=MU0mg9eulO3LIpArCENGqFytp9P2vN7fwXXr4xnCfY4=;
	b=h29mhaKYenMrYsU48U78Rid37NB6x9PG0w+kcRdWqKS0EHzNmh/4QJqOdvQGIENipIvA
	 UxBmt9CzMsdenjVEWDEF7rrg9aiQPbdlFkrXkBfXkJyCScge++LgoUCuORE9d76NzqGIz
	 H1MDt7fdxLdOzDeT/JN+H+BK7Sc9vsOIQ95CAytJv3O/8cWOHld5OpCVjYnWe9ShokPgR
	 aAYdgG2uYW+ltgafi9BSU3UArZ8eNz5TRlKymKph8YvkJEaGMPnO6SJLVZTeiC0900gCe
	 1eKOvn9QiLYsd2x6iuknDVReJuIhJmI9i9B0g4tuGCQVo3yeXWVHebMoRrT72A6KExw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lhpuIs3y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N4Jlod+Y;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FF16606A682
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 08:51:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FF16606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lhpuIs3y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N4Jlod+Y
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7cTR3508765
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 08:51:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MU0mg9eulO3LIpArCENGqFytp9P2vN7fwXXr4xnCfY4=; b=lhpuIs3yEDtq8zVU
	HbfU65OoQC6WjSTaM/W/Wfbqh9+3rXwCkJAZFnsDBBa4rgE/JysaBnaLurjjYluE
	yoMzJ5z3udHDONpx0tDMrSMUXO0hwfso0TMl8emKrK7OfFK6cdHfLOrzyAWm3UB4
	vRjQ2kRtTq3nYEE7CPrlEBRIJQk8aD+IzsmH1yp5Q2trpSM235nGGME/e3xpLin9
	8uWfClU9i+Su4T6dpnoPeiP4pfFc89PoRAFWhjfAs8x3T0rk5xlgIuwrvmI60S1X
	UORguzwsqC0I6g2O6pqhb2nAYleCZMBptCRwZZBRRva6A6bwMV/Jp+EExnIY3dAF
	cUVGlA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn2spy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 08:51:55 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b505a2bb1cso503306a91.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 00:51:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797497515; x=1798102315; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MU0mg9eulO3LIpArCENGqFytp9P2vN7fwXXr4xnCfY4=;
        b=N4Jlod+Y3MkUcj3zpBnRG8zyZioAH9NGx7ZAxHGmP8Qmsk/w5bTdTxUjk+NAE2lsMS
         C2c05X6mpP7t5ov7xla0MJhX6hf5Z4xtWZngpT3RgvWs9kISJEMHkDPQDb6773wdw58b
         WL9g2L1C6Skj+bvVkB9rrG2/fSaxYFmOldjC0o//qVyS2q9b37NlYmdWoWJ0GSziZhv3
         iFpt66ul2FTO7asuwBIW7Ef3gyvO0/WUjVSt3M6hM4vvuMl/C2wXtDOXwftfatn9ALO9
         Q5J2ESNNrfbJyeA+62vgIPw08/00uGIA+PvRvzYV4Z2uZU+0ba+RhCrkYH4a3vu8DOm/
         R59Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797497515; x=1798102315;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MU0mg9eulO3LIpArCENGqFytp9P2vN7fwXXr4xnCfY4=;
        b=npqm/l9p/RyPFpi8mAD/K9KyvW7+T09Y+8CFZ6SW0LmjCnMmU2VHLaka8+pbQAGIgG
         G5Y8a+tRN9hQAQO2Wc9BMhYGV1tu+BaLzo2JTaP/x9E3y9gfUkJv70KVcwnJSzFoFUPL
         i1kuidysJUB5PioWXTpsseOfWYWzK4RTzfRwAXBwyVoPY90xrOGRwkY0wmoocOPrv00c
         OEcMpfEHe4WaYxoeoQVvDS25/6KUrRxBVeedE+Yv48XmbhV98g2d5lDhqWrMLIdsnxdI
         nDH3D7bayQsP2QqyGMZy9Q77z769xQ7BUfqQuPn1WYMPhXseFLi+8biInp1GgS/Tr5kY
         A73w==
X-Forwarded-Encrypted: i=1; AL+hErGA+ZHPoCpMo/LPOYMBE3qMDF0++St1Lo83BgTR/VldJlT1kPvK96Yae3n1ifcguk1cB4sp8/LrpCj9YpVb@vger.kernel.org
X-Gm-Message-State: AB4q+uEDtTQymwHj1zvSUgUQWxS28kVXmmSGsk1xaaReW7aN7IsuwmXo
	XiaA8eocuH1xb34RThaWYNFv+c43loI0Sl4oh/cOV+AtAXyEwvE5WTC/w2pQ5XafXQb1MYgZAG4
	M24eskaS+/g3HKIORxKJ8fI6cYFz6gzQrVtwaHFPWrdV13vHLlhbMq4QjMu2DU2JHUnaD
X-Gm-Gg: AZFdTZcYGXLJ6wWFFJz/8EV+XZHwfwr/KeKvCSO5VknaWQHdzaAvLvDKbE+CJSVg0YS
	Tzh8ccRLF6vUvn+45ReaoO2lkjVdzFzAiLrghkTCqlV2giyKBsiUzmFYUfGzsi9Y03W66R1z6/O
	FHh5OxbHC99NvQsFH2TSyXXcuDXiUhxJHWBh7qBxn2OyQjhp4EFDJgw+px05GYd4wjC63hOoaIc
	pBrmf2CGhScYKgBMRiKR/6uS9sBPQA5fDiYOpa8ad/8UZeJE2EzKpguiw9E2pCNq2hEcBNTUO+Q
	6VmK0Cn3VH1EB9o6qMwd/AzxsyH3c/JGxy86limsdEoY9WOLDtnfPeMurLNTJfLwKR3stLkwx+1
	w/79RjDEUFn49dYwoWXV1eP9egqIm0svwFtdDsrdvp1x34TiQJcmHugqS4rJjKBmbctxlqgaf9p
	NQSY0HaK/5Vg/7L/BUng==
X-Received: by 2002:a17:90b:4a8f:b0:3b9:a25:a2f7 with SMTP id 98e67ed59e1d1-3b970265ef8mr738930a91.38.1797497514576;
        Thu, 17 Dec 2026 00:51:54 -0800 (PST)
X-Received: by 2002:a17:90b:4a8f:b0:3b9:a25:a2f7 with SMTP id 98e67ed59e1d1-3b970265ef8mr738908a91.38.1797497514012;
        Thu, 17 Dec 2026 00:51:54 -0800 (PST)
Received: from [10.218.42.145] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c03asm7854998b3a.6.2026.12.17.00.51.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 00:51:53 -0800 (PST)
Message-ID: <7894943c-597a-4f9a-bac5-79a8893d0b70@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 14:21:48 +0530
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
Subject: Re: [PATCH RESEND 1/2] PCI: of: Correct pci_set_of_node() return
 value documentation
To: Xilin Wu <sophon@radxa.com>, Bjorn Helgaas <bhelgaas@google.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        linux-pci@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Stephen Chen <stephen@radxa.com>, Junhao Xie <bigfoot@radxa.com>,
        Daniele Briguglio <hello@superkali.me>, dragon@radxa.com
References: <20261127-pci-of-disabled-bridges-v1-0-3bedcbe51cda@radxa.com>
 <20261127-pci-of-disabled-bridges-v1-1-3bedcbe51cda@radxa.com>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <20261127-pci-of-disabled-bridges-v1-1-3bedcbe51cda@radxa.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 8GKtWrqk2wnwbk_RIb9x9aRlXOQjRe0g
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzNSBTYWx0ZWRfXxvhEGuTSMeMr
 yFY8Z6b/Rs4txsvj7KPKEUtb2exdz5b4IuITqYoVA21CJh8d6Vg+/A338n/FkQehsMK1yx+gH4y
 BIXf0xe6VK2ag40z4D28XL00HX+P393umm0t1K2jciTqqdNUzW3GjHRbswoI1Bx+waO7i17+ux1
 Hvb3AZ/98oeXONiA6GLYUHjduNfVw4HBG/yYg9Ob19MB2rmLqH8EmFZBJr7oi6b4qWxrKcnlAbE
 bvS/ubOfOUKqHdyPN+i5tF6faZlOFmEjq/nA7NqTCqST3m4Vr0u9djcNbFWRJVHdRUofmtk6Wtg
 YeTCgwANv/qFVrdHnTf44q6qlw3OfroLHOybghXSIObofZMyUwzihfV1w4cIGpIVt8Pb/O2AOJV
 ccXgQ4oD22zCAsXjD62cRO099FUCKRX3J2gtgAU/++8Znt/Mvoy9mghVaGhk4fO/LdB0Hfde3rO
 bzQZ8twZU9XgPJKE/8g==
X-Proofpoint-GUID: 8GKtWrqk2wnwbk_RIb9x9aRlXOQjRe0g
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzNSBTYWx0ZWRfX1Y+vwfFF//VP
 eQo6M/EgHytyOfBQDalcgUh2uubkvMXaOuF6aPkVhDx/iBeDoDH0O5/07wtm1psL1B1SYzR+Ehg
 Tm6X/sYWkE00w+daKRy4LqQxjG3gDIc=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b23a2ab cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=ksxQWNrZAAAA:8 a=EUspDBNiAAAA:8 a=zv_5qE797hUBxoToDSIA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22 a=l7WU34MJF0Z5EO9KEJC3:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170035



On 11/27/2026 5:19 PM, Xilin Wu wrote:
> Commit 1a8c251cff20 ("PCI: move OF status = "disabled" detection to
> dev->match_driver") removed the availability check from pci_set_of_node().
> The function now returns 0 even when the device is disabled in the device
> tree, but its kernel-doc still says that it can return -ENODEV.
>
> Remove the stale -ENODEV description and use the kernel-doc Return:
> heading for the return value.
>
> Signed-off-by: Xilin Wu <sophon@radxa.com>

Tested-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>

- Krishna Chaitanya.

> ---
>  drivers/pci/of.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/pci/of.c b/drivers/pci/of.c
> index a51dff91b196..9e82c79be3d8 100644
> --- a/drivers/pci/of.c
> +++ b/drivers/pci/of.c
> @@ -24,8 +24,8 @@
>   * pci_set_of_node - Find and set device's DT device_node
>   * @dev: the PCI device structure to fill
>   *
> - * Returns 0 on success with of_node set or when no device is described in the
> - * DT. Returns -ENODEV if the device is present, but disabled in the DT.
> + * Return: 0 on success with of_node set or when no device is described in the
> + * DT.
>   */
>  int pci_set_of_node(struct pci_dev *dev)
>  {
>

