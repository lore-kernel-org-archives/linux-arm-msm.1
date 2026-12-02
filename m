Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796196791;
	b=w91rUsIXtApJYN/N1o3FN/f+6488tUc9C79X1P3RO6fgHdrFL0nJqcvpt/32sTky8Lm7
	 fXXc6wTxnPdzaaCQTVlnvH3JLfa/dRiDNrDSX502t1ByKdGYfsNL/qKE4x2nWG+bZ59sW
	 0Db4cwLoUoR0hilT/uiJtudGLQmLZJRoPmu55I743tp/nxfX2lok3rcYZG76nAV2f7D5X
	 vPVqAqwpFiR8X5Y3nJR7xVhOFDb45W87E1aS3tYJbgg4jEkqQFiuGAnzJ2L01ltR945zK
	 wvBJ9nWPtyTuSp+oYre7YWClQdSfeg1+etLoF7FWiLGrQ/eyeciV5gNnygYermyVGvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196791;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1N7og2GqKUhhSLYad5ARdQr94rAhDM1BnmnCiwBxHoU=;
	b=w3fXSlQfRlJmAtiKJXrpfBCuNZDjslG/OiEBBheeYwEzniYxPblX6+tFxkG1mxMADoQh
	 ae11bu3wuViR9hpp+GX9jv7+TB68cVt1q8dRndVVQcMm0qDDtatn3wU+JOmuixE/3JbQs
	 1clUzvLYEKAwLvtvWVITzv7lu8nL4jYc0mFEjajisYrBheGjzpk7a7ZBhUbdgaE/5HYJs
	 Mje7opMe3zALZXpoYianfbagYmBFFKZKb6JBWqg+uWrSBFnD1k/hOoaKoQgKLYglohI35
	 BJbBFRaXh/gOmhSXrAYfvc87CyFcTEBg5M68g09mDUn98UyFArCoVH90X5oHasgf2tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y1z7F1Uo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JhsCxv1+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C19ED606A322
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 07:33:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C19ED606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y1z7F1Uo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JhsCxv1+
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pKxu3193146
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 07:33:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1N7og2GqKUhhSLYad5ARdQr94rAhDM1BnmnCiwBxHoU=; b=Y1z7F1UotElgwUVN
	CyvUyh2V7woK/4OXLokz5p/utYXY9FoqhZEe5cfBaNRb1HnFkwAGyT1OqZ24GKsp
	EqvU5XNRzExLA+qaH89AL5UROjv/VSDtn+I/nBOpM0GyiZota2TdVs2zm+sVDKE3
	g9yw1zpRZ+X84SOaFvVNKEqLHqJtZw/bXvtAme0sheMTzmB+ugdMkTKANyqRDUh5
	soiDSCqGlkP0xr5Cv95XOqm7RED2VTac45yhDGuTdkewHi9JEqL23S8ipoD8kCnh
	zx0L3IZyvgDsmH80ZTLFAx6jy+Bfm21jkV4jph/LbsIyu1UvSveUZf8QptW2ujwt
	gUEc1Q==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m92c3m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 07:33:09 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f053f9631cso165260685ad.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 23:33:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796196789; x=1796801589; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1N7og2GqKUhhSLYad5ARdQr94rAhDM1BnmnCiwBxHoU=;
        b=JhsCxv1+6+9A8PSXRzx4NfvK6FiHA2XdRYZmw+8HdiTcIoCE/B+eccnZgM8lA6v1JH
         eq1CF4YW5TrwLpTAe9YUjNzQWCgh5DoN1EmvY8+ePYw7189mGjq4IhLKw+H0VIAnG97Z
         geEX5UIt6dUsNIh7Rx0lNzVsXomKZoGjx2TbBlJF7hsQ6V08hTAvzK6VJxIFnjolA4LT
         BU+1WC9HzCDGCxo5k0ij2sEyabXtgi45tsiwZISjMD2MtdFi6Nb9zXEoqFa+P6xodxsC
         uFKSQeqOAEt+l2FhfjogHNY8WRL2PpszODAJqWYv3Pq4ed/z5QHKMWjjrlH2tVOOvlOt
         Xwzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796196789; x=1796801589;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1N7og2GqKUhhSLYad5ARdQr94rAhDM1BnmnCiwBxHoU=;
        b=KjVboAnUXT13G6sDMgayoP3OcBsQ/8qy4QW1Db3VTSsCt6vFawJ1qkCsegBvrwnpmq
         oBq9vUWt21AVk/6XcgZOxWPcdI2ZoBXFPHgluYL0pgwuvQzeXbSHhq4BI9yyvDQZrrnz
         oarVEW8PIo1NJyojm6YzM3OMpKTPuhTljLjG7OtH41YPb11zJflq8C92xvhUDWh5DFrH
         /M9Dmk9v/ieBGsdZ/aGuebum2Xmuw4KZcq++AJFbB6mUtEfj3siidqUL7FIPeNmHnhwQ
         Lt7otxbsJyoP0xfTJs4kJwTDDawp6SvT7/U+qK2bz/5EbhQCTO/yCeWewFdA9PmVqYuN
         vBjQ==
X-Forwarded-Encrypted: i=1; AL+hErFQtYmc5WnY+l06gwDiYzWXMObVvekvZlOPjEbL94XERbnUatjnn3elKz1+Jb+3C0nlJblvlw+3VAatlJjY@vger.kernel.org
X-Gm-Message-State: APuU4Z9x4iM5HH6s9KIqHfG0zMPX+1lutcKaMrY+bsaAeZWZsETHsItR
	ysOw6G7X/6P0hkhv9coJ/RfVoFQ5PVknDDOyWwe28VcvZeY+gU0ioE8JklRwUUyfTUGNRoDnbD/
	ovjJtC4kDK0afgSqclZ23jFHIOJ9KJffdysD3aMyBNKXPZytJVl+vHZm9s09QE4CotQDm
X-Gm-Gg: AZFdTZePWp7xLRk/VALxemPGMuVcL45kVkhKa7JC7fJOvPdEwaopwyfTko7VoPyeaj/
	Wc/vMqwS4V6wzhTCrwG/A7uvzm7p/ZG6Z7sN2qO/3HaQriMUp6GcP4D7xYVXepMRYuHaOYclB+W
	s8nAC9gsCTerZj4dQ2FNhznXqXnLXnw4bz57916SGN4EU5AAytyNEpJnyyZ6HwwiTdbvn/+rf1y
	d/v/egV2GxtBuEghHsJYr6UHMqOTcBuT7BosrtcDvWfQ9Hc//YVhLARUBZIXXCET3VJPVJ5FwZl
	rtAREIHpZ8A8lap41MUDVKnwC61mn+GId67cphzRBGCCXbEjRYjLGEkhI1ydlq+Y5tCxMST6pcm
	HTU/i7oz74cePu72xPPnRLr7dLQdyl8rqOChfA0Mi9o2G5XMYzGbjFea36d+B7+nCLJ+i2taXjp
	w=
X-Received: by 2002:a17:902:f54c:b0:2f0:25ea:8fbe with SMTP id d9443c01a7336-2f03efb104cmr433009415ad.7.1796196789390;
        Tue, 01 Dec 2026 23:33:09 -0800 (PST)
X-Received: by 2002:a17:902:f54c:b0:2f0:25ea:8fbe with SMTP id d9443c01a7336-2f03efb104cmr433008965ad.7.1796196788720;
        Tue, 01 Dec 2026 23:33:08 -0800 (PST)
Received: from [10.217.216.99] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c42b1sm195064165ad.17.2026.12.01.23.33.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 23:33:08 -0800 (PST)
Message-ID: <2ee344d6-dd3a-4dbf-b0ed-3120e2b54a33@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 13:02:58 +0530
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
Subject: Re: [PATCH 4/8] clk: qcom: gcc-shikra: Register set_hwmode_dev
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
 <20261127-usb-pcie-gdsc-suspend-v1-4-485a08ffdc6f@oss.qualcomm.com>
Content-Language: en-US
From: Taniya Das <taniya.das@oss.qualcomm.com>
In-Reply-To: <20261127-usb-pcie-gdsc-suspend-v1-4-485a08ffdc6f@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyOSBTYWx0ZWRfX9pcB0E6y/YrQ
 7cueN0v4GKgLtjecNanC4X5s8Kr4GZJWs1ydof2u3K3r8w9J9zjO3ekEbDQ0Yt+mzkAZ3a3Z/tl
 74He7Ie0wUlpCuQW5uztY6MEUeWKK/XAn6pZaE/ZfeRZcg8pJg8ue79NJ2byRM09JbMQyU3c2lf
 vWfbN+PhFXjRirisYe1ISZim0x2E85Obr/7KKnj7vInQYINLjxSKlZBYkag/LBvOI011eb1/iYD
 k0BVLYjEe0V5wyxG1A2w61xyfIntmFHiqPSfiTaj25FerRgLZryE80N4i0mUYWvcCfvoa14lNPv
 HZpKe1AE6A6VLCIbPv/6mpzOEsatOmRzZa7cCBg6woIsZBDJeV1BHH/6a3Dc7SOSr9l1pxv184m
 d8SgfrLXDQFYB1hqRZoW1uU3FdET9dJQO8UBCOXEjIi1N+99wgoCOVbvK0rRjOjV53fGv5oC51y
 woxnCu49puadCFBfYJQ==
X-Authority-Analysis: v=2.4 cv=S/ZMU4sP c=1 sm=1 tr=0 ts=6b0fc9b6 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=KJZPgLzwd5gOjotcJNsA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyOSBTYWx0ZWRfXwu/Fdx7oD+H9
 z+2WoDo/iZaIljtEgzkbERmj5zE1Fd1D2oYQEKFx6v64YtUR6CGaTEfJwSoO5UrMSIv08tNKXgi
 bS0zKWEfDmvPIdxshlOpRMhB0o994l8=
X-Proofpoint-ORIG-GUID: J6SRZlOjfanZT_J4sknrj7_8co1hL5ir
X-Proofpoint-GUID: J6SRZlOjfanZT_J4sknrj7_8co1hL5ir
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 bulkscore=0 spamscore=0 malwarescore=0 phishscore=0 clxscore=1015
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020029



On 11/27/2026 12:27 AM, Jagadeesh Kona wrote:
> Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB & PCIe
> GDSCs to allow the USB & PCIe consumer drivers to keep the GDSC ON based on
> the requirement in USB host mode and PCIe non-D3 cold usecases.
> 
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
> ---
>  drivers/clk/qcom/gcc-shikra.c | 3 +++
>  1 file changed, 3 insertions(+)

Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>

-- 
Thanks,
Taniya Das

