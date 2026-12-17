Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497594;
	b=cvb+rtQQ/WmI1Uub3fQJJPsW1m/MqRiiGhZkQBcmj+ZiRnFoAKqsSJAv1rOP+SN46v8P
	 T8RAO44gsvJohu/cY++XjUXzsLVTzSvvpi6V6bz0OixvI9YNDYV94QnHAmiSHtL8SiAlc
	 QIQrbCimRzL0ahaQvRf2mAOO0nXXqTNQMHODENR/9e+PtbMOsnxl2zwGfhUBG308QK90u
	 A1Hb27kFYSJi3snYnykLUIbmiuxTFlnwdjlUBQ5OjUy2J6LedUmflHiDXAOWoyGp/39E8
	 EfU1ymLQc0U3OSvKTsivxFcv3NW4VsDO43B0RJogHyXi5XWs4ZQq4ndCC9LNVZ4DGfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497594;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=7eINSamGdKsaJeuO9dYGl5PItiU7ShovDhPsNKANnPU=;
	b=P3b2BR8tpguC4+CvrjLn3D2a7k8yhr/+w3W7LSXynsWUlhjSFqrOr9v/00ombjtnW+zO
	 mrDzD8Xyr6MbuOo9v8UoNC5u24A+mWbKK9dyLio7hzZcCalOG9ev6mNFitCFBH1h/GWwf
	 k4vByevIGo9e1B1/Wsb3ZPnRJrHM+IuzC9COXt+qWl0eoJAFHOYwzBJxTqu0+4WvbWpOW
	 z84ZGA4cMvr+mj7ZAUenhzp3ajIxXSXFXvrvShzBJRhRyaeh5clrq4hJjDMGqMNwbERWA
	 Thrl4FE7PyGTVPFmlW2X2jDHmxdVuE2R4DQMJQljtfrzJzINbBEdtjwPzZWhKE4HNog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZqIYVxE2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kYxUOIVj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5F32606A681
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 08:53:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5F32606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZqIYVxE2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kYxUOIVj
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7cVDs508807
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 08:53:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7eINSamGdKsaJeuO9dYGl5PItiU7ShovDhPsNKANnPU=; b=ZqIYVxE2qYKPrxkD
	QPaVczREuzn/39bSAu+FNg9v/bz/pLmVjHhdk2lhyij7bF/ry2CENTpaduzZ7PJ0
	MwHNjU8+wiP7JsIlbW2smQx4nQxvZy5OGUWujTgWUpgbOpbkU2UG2nUQ8QFUwAto
	ZSo1pEHdtED+CXLQbFNyCVcOWxFyr6XbO9xOVCY5CSojLTksH0drcWwxueBeL07G
	d5AKpfbmS8+u3M7AGcytBY6mTq+fMvzoC5MQRtw3vvuq5iOPqnHxiU6zpnF1nkc8
	+53gUlpp55/5WXgTsSBdH2SPxyPfNHK4wtNnBzzXt7rPH336kESAPkf1FtD1f+aY
	5CS9iA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn2svh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 08:53:12 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b9586deea1so877845a91.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 00:53:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797497592; x=1798102392; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7eINSamGdKsaJeuO9dYGl5PItiU7ShovDhPsNKANnPU=;
        b=kYxUOIVjZ3oqOLYn+MnHlI3rbqAvOd+fpPnSxN8qpnTLZo7UWlcLRQVeAazoWbkQ23
         4H+LL8xPWQzK1GIVSAoZLYghrQH04kzdYUoSsRIY8gfWnatB75PtQ5AQ4VO0lmnrOiU3
         wegn6UVrA09p9xUhadyoCnnlxXjFCgGoJ6+9M6tE3kuiU7mt4uDoi29VxAuDOijah5Z9
         8b9HZEKsGEcvv7oEyTLaOF5tf8Boi2fxpC+ZK+QAt8Lj06QbNoyyknYdfs/MV1FbEDip
         9jxqFChPlj941J8tsD6METtVDD2xqZ5chLAyeXeSbXyVZ49tDB06o68QsXQnYmyyOXSA
         hF0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797497592; x=1798102392;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7eINSamGdKsaJeuO9dYGl5PItiU7ShovDhPsNKANnPU=;
        b=qNaBE7A/BY8By+QQiyBMjkDrDYQif2vVzo7dqoPtv88GvSN+Fbe/R3tqBOdWHj0WBp
         vEzZQ0qf/cwtIM1ntIejum8NutxZnCDX4Sv0h5zFMFFtslJjNxhl2pZlsZZiSj3ggXzJ
         eLu2h8xh9yBz0NsSJXZR01QGi1vhYVnvrm0aRIFW/yZXZmGqkMxr9qfbxpnaGO2PTId2
         EKuT+G18zoXe8b9AWVarsUEq1N0RKbz6NXlF4zWcGCcstsTLxhXRphm3sdM88dnnFJam
         +L3ioOZor+OQ9126oAWu/djbhqn1x0Wks54jawr/f66olBmUKnPkt6NlRlVDru1N9tws
         2KfQ==
X-Forwarded-Encrypted: i=1; AL+hErEr43dZPOfjSFMhO1cGA5DcpKhfh2qDUdKYF1KgGZx4CPcwFLJyFqtuaKhwPIegQ8l87m2qcYuFYJc13CTV@vger.kernel.org
X-Gm-Message-State: AB4q+uGoRPbiMNyVXWjawDW4GOiNOIsls23faFKZwMZv93M3/4xZ5nt/
	ShWkzOCKgyjlpyL8Hk3BXVF6HLLZ+QawzwNWawNic1EEmHVqyzpr5DmoIqj1U5g+ABbYy1A9mt0
	blfGaftrBasnftKYwRcoN2L3TsFF0mLn3y5tfXKIJ5bL3URW3by1TKkZ0f0xrPNrYG6Si3QQVjc
	ZQ
X-Gm-Gg: AZFdTZfXScl24EzYs34I3RVXMMK80fruNVyQjpwDhA7sIzRA36us+fVTIqt/aSUR8sE
	OlJVXCiIgfUKKJ68GWW3Uf17SqBSVE3vJPtPSXVKfpaS93cyuCU8xTr4fNFgcz9Fqq8I6QmYkgx
	s++ezp3+a3YXa8HhDfuFW0I1rkG0fPZg/titTTZL3iVs2bHp5YML+lFO/Wgr1S+aaZPX6skofTG
	+yCN0SfVRI1gbIiz0miXaXkXZl34rzoxuj66PKNftwxDOpnZiHFgXaDGoY7xpqYD8fDIY43k5lH
	FS2tzj3iTSf3+bJAAifKVSOCSeqgkYQ2XwMd/9ZskKHaiBqVG5Bse2QcjCy0/mapNaqA7vj3jWj
	dUYlu7hC87OaQEV5NNDVidgI6TT8TSM4GWMKWMEo9Yl0l+TRPZm34bqNgaThralBhEI0FAHRi+B
	CLW5ZvG82caRhC/PqP
X-Received: by 2002:a17:90b:54cc:b0:3b1:d40:2c4e with SMTP id 98e67ed59e1d1-3b96f3c0477mr676494a91.0.1797497591976;
        Thu, 17 Dec 2026 00:53:11 -0800 (PST)
X-Received: by 2002:a17:90b:54cc:b0:3b1:d40:2c4e with SMTP id 98e67ed59e1d1-3b96f3c0477mr676484a91.0.1797497591415;
        Thu, 17 Dec 2026 00:53:11 -0800 (PST)
Received: from [10.218.42.145] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b945e30ebcsm5768387a91.1.2026.12.17.00.53.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 00:53:11 -0800 (PST)
Message-ID: <0f6779ac-c137-47a1-a154-1fe03fe2364f@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 14:23:05 +0530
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
Subject: Re: [PATCH RESEND 2/2] PCI: of: Avoid config reads for disabled
 bridge nodes
To: Xilin Wu <sophon@radxa.com>, Bjorn Helgaas <bhelgaas@google.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        linux-pci@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Stephen Chen <stephen@radxa.com>, Junhao Xie <bigfoot@radxa.com>,
        Daniele Briguglio <hello@superkali.me>, dragon@radxa.com,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
References: <20261127-pci-of-disabled-bridges-v1-0-3bedcbe51cda@radxa.com>
 <20261127-pci-of-disabled-bridges-v1-2-3bedcbe51cda@radxa.com>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <20261127-pci-of-disabled-bridges-v1-2-3bedcbe51cda@radxa.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 9DKFAW5kv3gu2c2B77T-JQ1fRhP3d7uF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzNSBTYWx0ZWRfX+/NVGwq/l1Kd
 j2gqWNlc9tRgaj+XPeXK/0GJoenN5T8FrGbzP/Sm42Lz+aVK6aDT2ts2W3o5XVxQmyJjayd/3dI
 T4qJuqroC37mCbSXdJcKtKk3qoMK6t0QIGTSPYFSj1b1r8rPVkkQmCmLr9ZEwshzNEjsnhTvr4B
 mhQTPYfGpAGE4bSYNOgsRAONHjLToWigWQs+61aGkKgTH0S9kmjaJhVo6RyUD8ochZRh7PbiZ6L
 3M2K8rcqbMbHmWTQVsc80wOoO/XDyEAhI5hHmOljjZIXDBWcPzwJgXfOPY1kbcMTdem3XUZCSkG
 xJpeom8EtuZ7jDsasdxvAZpNkPrkSpOJouxa59m0EJtFr+7r72Jf+heXtZ4UqKV/nZyCYK8UTOD
 3SFGYSkjkTGv4+5Rsd1fVcY7hStjtAryjCupD1jQcGPk371dgnclQMIMeZgE8tjrM3YG9PHImzv
 nhLyPY8V4UDieYplazg==
X-Proofpoint-GUID: 9DKFAW5kv3gu2c2B77T-JQ1fRhP3d7uF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzNSBTYWx0ZWRfX1lzv15l5N91B
 6FF+S9ahcW192JeifMMQJHJNutQdDmN8VlI/GStMCSCl8N8Y5KDvkRFW17c/dNz7zi1IWGKCGz8
 06hHU8ZREUqIu0VVG4eEl+l6eeo1Z3k=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b23a2f8 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=ksxQWNrZAAAA:8 a=jHdlevJQDPwDMGolqikA:9
 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22 a=l7WU34MJF0Z5EO9KEJC3:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170035



On 11/27/2026 5:19 PM, Xilin Wu wrote:
> The TC9563 PCI power-control driver powers off external downstream ports
> whose device tree nodes have status = "disabled". On the Radxa Dragon Q8B,
> reading the Vendor ID of one of these powered-off port functions during
> PCI enumeration raises an Arm SError and prevents the board from booting.
>
> A Configuration Read request to an unavailable port receives no
> completion and results in a Completion Timeout. The PCIe Root Complex
> reports that timeout as an AXI bus error, which triggers an SError on the
> CPU. The link between the Root Port and the switch upstream port remains
> up, so blocking config accesses only when the Root Port link is down
> does not prevent these accesses.
>
> Commit 1a8c251cff20 ("PCI: move OF status = "disabled" detection to
> dev->match_driver") kept disabled PCI functions discoverable so that PCI
> fixups could still run, while suppressing driver binding later. Preserve
> that behavior for endpoint functions.
>
> For an unavailable device tree node with device_type = "pci", skip the
> Vendor ID read and return a PCI error response without accessing config
> space. This prevents enumeration of the disabled bridge and its
> subordinate bus. Perform the check in the generic PCI enumeration path
> because probing unavailable bridges is not specific to Qualcomm hosts.
>
> Functions without a device tree node and disabled endpoint functions
> remain discoverable.
>
> Link: https://lore.kernel.org/all/fsrr5xg4plfknfcvv5co4ciklz5pywa5bbfxbthwsnjevysr5v@myghuxblnend/
> Link: https://lore.kernel.org/all/r22to3joold7ugzwolni4qahyumcekbyugrl2bms3xmiysqtgo@hu5s3dnyqwsj/
> Acked-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> Tested-by: Daniele Briguglio <hello@superkali.me>
> Signed-off-by: Xilin Wu <sophon@radxa.com>
Tested-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>

- Krishna Chaitanya.
> ---
>  drivers/pci/of.c    | 23 +++++++++++++++++++++++
>  drivers/pci/pci.h   |  5 +++++
>  drivers/pci/probe.c |  5 +++++
>  3 files changed, 33 insertions(+)
>
> diff --git a/drivers/pci/of.c b/drivers/pci/of.c
> index 9e82c79be3d8..37e9062065d7 100644
> --- a/drivers/pci/of.c
> +++ b/drivers/pci/of.c
> @@ -46,6 +46,29 @@ int pci_set_of_node(struct pci_dev *dev)
>  	return 0;
>  }
>  
> +/**
> + * pci_of_device_skip_config_read - check whether to skip probing a PCI device
> + * @bus: PCI bus to scan
> + * @devfn: device/function number to check
> + *
> + * Return: true only when firmware explicitly describes an unavailable PCI
> + * bridge/port node. Disabled endpoints remain discoverable so fixups still run,
> + * while driver binding is suppressed later in pci_bus_add_device().
> + */
> +bool pci_of_device_skip_config_read(struct pci_bus *bus, unsigned int devfn)
> +{
> +	if (!bus->dev.of_node)
> +		return false;
> +
> +	struct device_node *node __free(device_node) =
> +		of_pci_find_child_device(bus->dev.of_node, devfn);
> +
> +	if (!node || of_device_is_available(node))
> +		return false;
> +
> +	return of_node_is_type(node, "pci");
> +}
> +
>  void pci_release_of_node(struct pci_dev *dev)
>  {
>  	of_node_put(dev->dev.of_node);
> diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
> index ba3c3fddddc2..7cb1d04d947d 100644
> --- a/drivers/pci/pci.h
> +++ b/drivers/pci/pci.h
> @@ -1244,6 +1244,7 @@ u32 of_pci_get_slot_power_limit(struct device_node *node,
>  				u8 *slot_power_limit_scale);
>  bool of_pci_preserve_config(struct device_node *node);
>  int pci_set_of_node(struct pci_dev *dev);
> +bool pci_of_device_skip_config_read(struct pci_bus *bus, unsigned int devfn);
>  void pci_release_of_node(struct pci_dev *dev);
>  void pci_set_bus_of_node(struct pci_bus *bus);
>  void pci_release_bus_of_node(struct pci_bus *bus);
> @@ -1284,6 +1285,10 @@ static inline bool of_pci_preserve_config(struct device_node *node)
>  }
>  
>  static inline int pci_set_of_node(struct pci_dev *dev) { return 0; }
> +static inline bool pci_of_device_skip_config_read(struct pci_bus *bus, unsigned int devfn)
> +{
> +	return false;
> +}
>  static inline void pci_release_of_node(struct pci_dev *dev) { }
>  static inline void pci_set_bus_of_node(struct pci_bus *bus) { }
>  static inline void pci_release_bus_of_node(struct pci_bus *bus) { }
> diff --git a/drivers/pci/probe.c b/drivers/pci/probe.c
> index 27008e2ea5af..ce29bf78a6f7 100644
> --- a/drivers/pci/probe.c
> +++ b/drivers/pci/probe.c
> @@ -2586,6 +2586,11 @@ bool pci_bus_generic_read_dev_vendor_id(struct pci_bus *bus, int devfn, u32 *l,
>  bool pci_bus_read_dev_vendor_id(struct pci_bus *bus, int devfn, u32 *l,
>  				int timeout)
>  {
> +	if (pci_of_device_skip_config_read(bus, devfn)) {
> +		PCI_SET_ERROR_RESPONSE(l);
> +		return false;
> +	}
> +
>  	return pci_bus_generic_read_dev_vendor_id(bus, devfn, l, timeout);
>  }
>  EXPORT_SYMBOL(pci_bus_read_dev_vendor_id);
>

