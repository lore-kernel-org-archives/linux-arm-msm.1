Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992049;
	b=02VQVcncKQwEb+qS5L+3fw+CDlopC39iy/ohBl2JsYCWlA//qv0ZyRzFX5WQk+4V6E7W
	 TvZ+rygECPJ3a0yiWEb6xNLPie7fxk7anVszAMV2sWYQyV9696G0uDkCnswQ+SshUG63C
	 g0Z/agLB42Bs2jTQ4wn0rPsnuIIL9wybP48bOs2wILc79cLzNCObyK67pDcbmFecUVI5Q
	 N97cvC3rRB1dMSpO0kGI0Oc6u7dIwv06DGbW25nBzCgmxb4bWXHTzKr5PTBh+zOXq+FNi
	 uus4yoVZEJ+vxbT84AvzWQueGLEvrAqlDUK5wdFjAjUslWlxdYqAN3RgB7PrqUVo1wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992049;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=at9CUe+u8OiCuK9BPejBKJr+9LN/H+WLZI5QEv0W88k=;
	b=Nah/vU3JQtUs041wA/Kl/z3cC6wQ0YgtO5pZGRFCml9HU0gYD4PfDqcAjGbnQWkDqgKh
	 Fekuf7bjv6a0n8PP0pP+IbtqHC7XKs6bLZ/A7Sl9bcMRrxzYvx3ABS73RjBpACXO74Lmv
	 4sfk3KXGMukmFhuNH1jvGH5HK5FZClTQXTnhTXXzsKH7Fn+q8cpzdjOeNg+LsLpunYcGh
	 YnckH6/ha3pDcNoc5v+PYnl/LiG3Ta63rHWxmoQtmEUrqiuyo9X2xpa8i3p0m2AKF86XX
	 TmZWXi+rnVT14VNlU+/staxCT4A44ZJwNssK7NvmOm3V54ULSpgnbrhnugGWq9PN0HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WyX9BYSi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ATqN7rIl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7CC3606A339
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 12:27:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7CC3606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WyX9BYSi;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ATqN7rIl
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8qCmU3115222
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 12:27:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	at9CUe+u8OiCuK9BPejBKJr+9LN/H+WLZI5QEv0W88k=; b=WyX9BYSiTM6WycuR
	tuM7BiaG6FTLmqwCB9Ki/3CJAGO9PccPhl8MgU4AmHZ3nn+qpA3wOXaHS8sa+V6K
	d7CZzIcvoZlsqSbQ/PCDTWNCBVVuU0yvks6MU3RmjC5zE8u3y3GnftuZVaA5TgiZ
	gvzg3y36SiM7nwmtEBxCqwURQHvfUIm647+gzhhK2FpmuOUV5YTylcpLLU4/xeti
	d/87cw8pBgfwCzK/iMGK6zSKpyFl/nxzTsnbP9nDSfs44D+8n62TlXM5InAktGl8
	XZUvesbnGuBoB6EWvrKq4vmLxXKSiom207l17RGnWWg/zeDZy1zzc+7zP3w5fu2G
	8A7s6w==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3htjye8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 12:27:27 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55d2d54356fso2503391cf.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 04:27:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796992047; x=1797596847; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=at9CUe+u8OiCuK9BPejBKJr+9LN/H+WLZI5QEv0W88k=;
        b=ATqN7rIlBVYhMsVGwzMj24s4+Ws9g8d90XgrsqxDll0etFEI/DvIrohrDQsTUrcM4N
         LIBmW63EL3f7+KPklbBvNM9JnU/iNxtebXrhvejIMc3J2zBuleonkX0yVNlP+6Vfj99/
         zxrn2nBReSTL/iCmXrk+xWN/dNNh6jCe3+pJNRSk3pUZCKhC4sw+BeI6RniaB1BXpZC3
         h7IVNpxGfOPj4qEEQsV1V5wCfn0FRta1QzCPxAz+B3DtqTOr502vhRaVbsLvd7MFAlKh
         6zcOOtLD+CErjRedtDD/9614Bm3kE/C4qRtof5FoP5+lKnCNyB74exlxbzhCtcKKjMfm
         IJcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796992047; x=1797596847;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=at9CUe+u8OiCuK9BPejBKJr+9LN/H+WLZI5QEv0W88k=;
        b=HrxHbpsYwcR90csdEZDfFP3M4igOis1xUBKnv4MpM4c7oez5XKtmNXiLjNGAH81qJH
         +9QzgCJyVRzm1mAee8zy3agZd02ahlLUhFvWdga2ADrfoP8uRHSv/h5U1VXYOaiemfQG
         aJQ/mZTRVytucHHb3DRJhPmCrG2N0f91STY58l22zV26Zr8wjpRVy4xU1YmjCikbnvay
         zE6gNHcoGSglW4MeKd9kJH2x/w6pkn/ZpzXjb2rvT97nqFwPcwOynfxqbhDJAb8DNhp+
         uGZJ0gOEFrYDunY2f6iksr0nRCEHvrUYU2GqVg7q2TWBDfto4U+CfpcCr/2lCXYJ843T
         dQ2Q==
X-Forwarded-Encrypted: i=1; AL+hErFforI/GIWp28BGOZn4QD0q7Xcr4YzIh1JeuuK8xo9tR2eU4v0DgwQRfehJ7+DVOMsYAEe0x3v1XLFAyvMb@vger.kernel.org
X-Gm-Message-State: APuU4Z+P3apUHydloifkMd1A+dcuVLpCqnT/8wdsfjgW7ladsl9Op62E
	B60Sy591RyTSprnHvp0+ofeKso+y3wWL725E2TbiprJUFX3FRSv2r7nnpo87+NXeIKbny1lslH9
	fzs918WEKQKQ+lYE5396/ZWeY4IzmEngSDEw9qWlj9EAls+8wIVfNGNVnSaIzTaGc0xKQ
X-Gm-Gg: AZFdTZdt2Jd8x8dB/0onJomiR9dDAjmWawlFwfAiO/MEnPCajpMz41G29LWHnurq3k1
	yL3w1v4ZlepxhpzlA09NPE+IVZ/xJp4pPe2KjZLBYDfuyN61Gb2WaJiiHlu8kUWP8DOXRcKK3oZ
	+laktJ1jNf/Pn09vmq94vKQIljEphYDe8xBwtOys7H9BWx4aDvy6RZvXbZN7T/p5TxfouJK3pNr
	+uxx/vm7LksLUKjtm94lzY1F40AFjesS0Mn+e1ly5IL+YOfZQSdSgzhhznwETz2tHuUnXRLr4sB
	ye6ImeQiOqSV5k5uyu1umwaRKOtZgu1S4tyQ2XTE/3/HJkysKphGIL8OnGhNabEOXBsCyb4JmXI
	FHlA0q9vD4hU/pZbPhN09ZhvyJg96HMRtdVMeSa1q1DRxwWLmCnxZb9nhuELpeb+ib+ZUooU=
X-Received: by 2002:a05:622a:9d8:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e9fc49057mr13384911cf.1.1796992046821;
        Fri, 11 Dec 2026 04:27:26 -0800 (PST)
X-Received: by 2002:a05:622a:9d8:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e9fc49057mr13384331cf.1.1796992046385;
        Fri, 11 Dec 2026 04:27:26 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c160a381d9sm655832a12.24.2026.12.11.04.27.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 04:27:24 -0800 (PST)
Message-ID: <50e5404a-38db-46bb-9ccb-314abe15d3a8@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 13:27:20 +0100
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
Subject: Re: [PATCH v2 1/9] clk: qcom: gdsc: Use GenPD hwmode to keep GDSC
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
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-pci@vger.kernel.org, Ulf Hansson <ulfh@kernel.org>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-1-9d9ef2e48434@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-1-9d9ef2e48434@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0OSBTYWx0ZWRfX/mtz+iW64NR2
 dDnJzuLDVsr8NngeV81zY3+DcAuFpRohx//S+PZftQ3+3wQvre6Zi2dlLkKSKBMfON9vQtnaF3L
 4vkPwVWiOmAoCqsnQFl496iE+Nq6SMiwmNON/LGgYDqwfugfkcMTWyBK6YMkBw8p2qrHy4gacl6
 S9KuSNqPo20L/Tw+G1X5GAy9rcoe85K85Z3ByADqFM9Nfv3sxiGd3f4Ro075Uez4WCSf8HlQXN5
 lq0oW9TW0q9leJ8fggzGk7I6hbIm617ajyuuRZ/BNh0/lfKb4roRwbeAbGMRVnF/LwgBblEV7Ul
 NDqCm1P7+m4zFyLI2P6Anig4KYuWBCaD9uUAZ+JIuA++rCSDFiZT2QbHWACcT4Yu30EaE+K9r5m
 wwuLdRyLmDW3EENgHgX6QZrT6bZyQ37NH3T7PZMG8AwbWjrJvQHqx1ylElQL1EbQwRbKpnlO+Bu
 mpOUD1HpiUf9/t/6BGQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0OSBTYWx0ZWRfX3m7hnilP8Bu9
 DeXSxXZBzgmNJ2kZV0L0HIdf8y+n8OJsgmBfTDc0SEY//AdbevHg4rtF5Vb6Wo3Q8e2GeVXDyvr
 cZDUGt4u75xwv9GnETxk50HNUIXJjPc=
X-Proofpoint-ORIG-GUID: rGypgJKuszFVW4PMX3Y3LkQZXqCnCq6c
X-Proofpoint-GUID: rGypgJKuszFVW4PMX3Y3LkQZXqCnCq6c
X-Authority-Analysis: v=2.4 cv=F+HC5ahN c=1 sm=1 tr=0 ts=6b1bec2f cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=MjB6iF4OtMoVdDMQ9_EA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110049

On 12/8/26 4:45 AM, Jagadeesh Kona wrote:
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
> Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>
> Reviewed-by: Ulf Hansson <ulfh@kernel.org>
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
