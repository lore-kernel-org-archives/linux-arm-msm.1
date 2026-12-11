Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994037;
	b=2I7kW/TSCm6fxWYVwl6z3IT1zDZ8rOkgzdj6dxsliKaGio/oeNhC1znvSOHI89jRDhq/
	 dLXhBa138/ndL+cpJC7RyGYxZJ9DW0rTADkCiUjE1fjawIxRNgcU9+OWj/SMnPuIBcO8e
	 gjMavpw6POMh1S+61M/AX39kGlGs2KNzK/IKIToUaLdywl+yYPKTcB4NBA3NYChaKaEHV
	 w3UyRN55Edw876X0SiA5rCSSRiCw63DOv+4fx+BDuT0QOIdlrsscqo1i/Tx2JvfgUqY0T
	 UHd4OD6pheulKjCjGPHEbpQayq5HemPcbdRse65IwW0RUwdySKhWkOiBLYr8YGAYXZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994037;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3cKX3qgX2wdbQ4cDdxnSuVYDVpiChItdKyzlo2t77So=;
	b=aiJR4rd+GfIiDiP1/H9lo3IsdoxssL4wlDA2yVfN+INQZoghSJryfD88lO1HMbczX1L9
	 lAZkNqbgPkMAFy3NaV5LtBe5EG7/k+JwaH8VTGWbxwSBxC+nOoCKcEiZ2eXETmzBnQpL/
	 Y6G0gV9dEGbhTSoTRC4kesO2wYx7RPNFiULfkb85lz/UdCMIU3tC9CHDVfwnofe7OPUCH
	 D7S2pnQReu/IoDos7HTU/XuIf/3Q6VGOFFzkieiJOt7rOEtcqrTknrj6KNER4viifKVVP
	 wKOIoabxRCrfol7RyyKBqaLnWgRgxpZpiSB/N90xN0nw/b3EEPi2RQbRZ2cUyON+I/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pKKjv3Oe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j3WL0HG8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C479A606A327
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:00:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C479A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pKKjv3Oe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j3WL0HG8
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pWxG3513085
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:00:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=3cKX3qgX2wdbQ4cDdxnSuVYD
	VpiChItdKyzlo2t77So=; b=pKKjv3OeyAULB3v2J2d5TAWhbexnhpgAzwI9/qE3
	06aWWt0Jwr7eUsax0Er+ftXexlkYxt+gW9ollu+G1l4C3TtbYOrsiidmflcGCuWf
	Zxmdmvf3WuzZbQ3c98vdPBQErVUUVgxlskR5x0LvoNBaixwfqiyWes3+3nhWlG3d
	9KgMJAw8zC5IPLoJgZdwSt0BLXSH6UaCB26uC4NC23PxwCfS6a+c3w7a1uZLWjcg
	Vps3uhTsZI/xS4SJAoergx2pNX6GsCi4xZGeGD1qVD0zdBDubTfh4QDQfx+jYCAa
	3onqOa/W7BFsbIBFJKbV3jRIYYQtR00qsmTckfs8JuwCnQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hdbb4q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:00:35 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55c5cbc838aso22127331cf.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 05:00:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796994035; x=1797598835; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3cKX3qgX2wdbQ4cDdxnSuVYDVpiChItdKyzlo2t77So=;
        b=j3WL0HG81xYXR1VdYvNDM028lmspUbqHAwhC5jkx0z6vB9zPrC4+WpzJNa72omA3v+
         xy5hjBEQ3zm5QuaNRfTz0fxr8mX31khAFFJsu3UFAnGQpJ4f3Efqe/xhhtanXPmxJzgY
         ZBeMZcjWJ1rBRsm1mkAUPzBXUvrPXSFpTLiCv4iSGfbjzdNeUjyDuNvIPFPRLl2PN+Gp
         QIOrOoqSwrz6vDIVAlQXBmVtZ197vVH+8Ky7FuXwy5ZPFCfriMLqF43Urza8UAM8GiFT
         fqab1rCWRLVQirhHQuDtqycOXKFIbiA6M/QJV0SmP1mnqTlHSiUZCtOFB9p9ggz0kZpE
         wKog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994035; x=1797598835;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3cKX3qgX2wdbQ4cDdxnSuVYDVpiChItdKyzlo2t77So=;
        b=2gnRDw84AUlaBJs4X3F53tiNI/TrcYAYzzaZbdlv7tJyI39rZhjS7sBRk/Q/SBnhYR
         j34Nwip06NWO4t+ZoLILtdH8np7XJTUsLKH2zmaYbmzQdXbviZVnIugcAG1wSG/PK5Cm
         fqP1jSmkRqWT3sxPTqMO36EgweJ4aghEZrb6Sf2DXAecGdUbvDLUPiJ9G1Zq0wWXKhby
         kqRvbvTSDD8KrYBCXHzPGonVutzvvCW1UjvwD31RNg0y6cp/YZqvdoyRu5r+xjP69B7a
         JKiLYX4jGwZiBQSBl8SBjJ+OOwghxPrrqHLZDySysBBjfNibbMo1T5EcXnrLIQe4Fugn
         hiBA==
X-Forwarded-Encrypted: i=1; AL+hErEqs61ckfosjnu9FpAAnBnTmpWVhCM5t71N6AanXjSnUhxLrvC4mSsLUsfQxsOWm7rCzLE2Dag26pKvbOV0@vger.kernel.org
X-Gm-Message-State: APuU4Z8e0PF8swhzCkUZS3hgJphXH9il7Ls/d6qCK061yCcbvgLbcxmk
	L4fKCMj5D80ybe1vZfW9fHnLusrclOhkklVLopbi0kYi/TpEFQtkZLW4gbCo5gZIM9GgbPRdoE/
	l5UWUXjUNriK/EYS0nkxyr6dczKJ/KsKFe57SPMzvXHfG7oXmBcr6FCSuekAqB9IKblD/
X-Gm-Gg: AZFdTZdToY50OK3FaHcdHBNt6yM1ZWaq2t2UW6UPWPVHM6S/YysrVX64ovTKBGqdXEC
	4Vo/RgqQNNknfdrc6w3HOU3kjtdXnAAiJ83uVMzvCgJq9/JAs4ZUtKJdb4v2geRa69n80mRV3bP
	x6U6xehzg6TOihmJBGGWO0ReY3jWid1arx+oyzY/OOhH24T2jTVh4Gilx9tearer/LF9a8p7UQL
	69HqFmMlRgP0VwIkYge+MmW5+lROnRM2Ob0lt2PzNIWfrZfIK2I3h7uKwfxEe9OdRm9KlYTKzQO
	PT3Vv4dQ5qyUmO36aQk2+Oila/Hg0CBu3XTp05ftBXF6AQ0rKyeF9whAag1m14xSFTwU6hp7327
	Muu4851gHS7mgjRzSlJsYxKaPywb810F6SqDF+M6a/YqyAXTojGry6O1PoBo=
X-Received: by 2002:a05:622a:a586:b0:55d:bcec:fd23 with SMTP id d75a77b69052e-55e98fa9878mr42751181cf.10.1796994034393;
        Fri, 11 Dec 2026 05:00:34 -0800 (PST)
X-Received: by 2002:a05:622a:a586:b0:55d:bcec:fd23 with SMTP id d75a77b69052e-55e98fa9878mr42749801cf.10.1796994033540;
        Fri, 11 Dec 2026 05:00:33 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e33f6ee118sm4815690f8f.8.2026.12.11.05.00.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:00:32 -0800 (PST)
Date: Fri, 11 Dec 2026 15:00:30 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-pci@vger.kernel.org, Ulf Hansson <ulfh@kernel.org>
Subject: Re: [PATCH v2 3/9] clk: qcom: gcc-qcs615: Register set_hwmode_dev
 callback for USB, PCIe GDSCs
Message-ID: <xbkrnl532p7nv6gjzfberxf24ckbhtad47nwglq6f4yhku7ci5@tff6e3aydin2>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-3-9d9ef2e48434@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-3-9d9ef2e48434@oss.qualcomm.com>
X-Proofpoint-GUID: 4yr7MYRt_0LlKF99Y013D8xE5Wq5cx8r
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1bf3f3 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=KJZPgLzwd5gOjotcJNsA:9 a=CjuIK1q_8ugA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: 4yr7MYRt_0LlKF99Y013D8xE5Wq5cx8r
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX2Pv7sCalIpON
 xa5H2/0TGI4DKEOe/eywZ7zOnbptOco4Ge+b1276Ocfif65IY0lOOUEVwyBxW6aBH9J4MeYqpcZ
 S1vZXJNs+/T1wNJ9iaphzJF7K4WfFgpuHHsMnrC9+DrA6oK5Xm7Xfaue0x9AlEurNPGHsmOxWXp
 ERN4YJdCntUG1T1/6OGaLrZMUyfTD6kGlbJu91DhO3e/nJtunkqRQnEcE19VGW1MjSEKxJb/EVi
 /TvoreO6c7w+sWb/Ez9/pnYs98xAci/X0FqxdfqWKKddDMObqu1JfoZRFTIE6NvdQTtmAoOAt1T
 1ssyRHSTazTfVE1YzdVoj4iNDYpUvwb44xJTA6QjjBSF9UdSG3pwmyPzWwfnZNXMOPt5SCmxy8L
 iRiG67pqiR81bBWfrSZUZHPMXwtQl4sWdb7t7g/408dlDbLOvIRwT8mXrtzP42XATqN6BVVg+5q
 oUHEPJzdG+Q8GnxR/vQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX4x67a2xyAQKE
 bPFzqYr/nv5IynnLmNT+VgAoE9/HuAs4gvWF+mLT54ilQGDJqdfRdw1viJmm1gsjDqFHV2442KK
 PZnXJmtCFf1RXyrY7O/Zsu1QkjFSSy4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110051

On 26-12-08 09:15:54, Jagadeesh Kona wrote:
> Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB & PCIe
> GDSCs to allow the USB & PCIe consumer drivers to keep the GDSC ON based on
> the requirement in USB host mode and PCIe non-D3 cold usecases.
> 
> Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>
> Reviewed-by: Ulf Hansson <ulfh@kernel.org>
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
