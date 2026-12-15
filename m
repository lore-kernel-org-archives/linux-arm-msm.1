Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337871;
	b=FX81Osx04ZuGNFUB33U56+o/9jK1eczBnhNTlsPczcla1m7kxRmWhyx29jKMvrl/1wxX
	 dpGV4zItl6AMv6SjcqMDH+MOlnIRslLba5ESgMsKRllJJLSpqhMw1uBhlbz6H3U+CsG3W
	 Xm54uW7DIz6LdCG1Lc8z+ACsqNS70n5zFdbNg6pNWaGsvL5oGby3UNLOGwKy9RAECzHbY
	 sD7xssikFATgjx9xUVET9CmnZxRoN4JPYPuypePn3ng7hogWJ2JL7wYzLB8XO+iNUhBXq
	 niqrTYiW3cAXS3J1lnvY032qPtPChd5ClVnwz9z5s2a5dq4ogLTttBUgbGh5tvRG2Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337871;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+sUKG9D+iZgPAgAql0HGGWlo5yMKzQsDlme4/pHvl48=;
	b=oEaMuySUpQ6yxAz6rEagbnqJVOVxf0lvSsNd/PC6dqzDzqsPqwmQhN5biwGBpXNUgMJ2
	 ghI4ffu3fBD3SunpOTQH7d6n7XGzEBD1uAZrodmfL6W+6cQza3/KsJyOd8K6v9JT466fP
	 lhQqGLJCpc16VhvQrJ4sRX5hlhrDD3YFwodwQ9JDPyzgo1w/3e91WBCZlJCTTMAiV/MlJ
	 GmkdA8YK/AvHeCQl+cyNTwoUm8uysx38UCQ5VXTpYG8A+dyDVpKYEwCfYChEA5zxG1qMB
	 DfEeS4T32HeYMcmIWdY2RRYBciTpVM/pl4IJ8FF2gLe3+ifr2nOVkERk4DOQgRktVoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mo8z0OXe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SRW3bO1n;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6869606A326
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:31:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6869606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mo8z0OXe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SRW3bO1n
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9NOC72763032
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:31:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=+sUKG9D+iZgPAgAql0HGGWlo
	5yMKzQsDlme4/pHvl48=; b=mo8z0OXeNSSxtvHkRYA6aZ64nu2LFxa138AjhJGp
	i5TZL2H3BIckzCIYeOklVuP8/BISl+KLk/J6U2gs1BjtIFziJPlFCbKahSsB/fQh
	U+RvuTulT8UYqyOZnCFWzpdjfayBR7zTjPyO7LoFkA31GyfyIq1FYwMkKzLpGT4G
	yQCUi2de58Z1vY1yfaCzIamm2DnrraUtumjjxjgXO+320bPgRe4AJ160jp0GpeRt
	w8Jmv6nvAzla3VDg53T8WYa8Xji1U3+8/K+XmjYTnSuGeVJmccU7zR9aHBf8xmSm
	Hfv2LYO2ngpl5KbnOx/Y8vK0x2w1on0KjUmTIqB/Tlw3SA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5sbcfa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:31:09 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-30bcb065bfdso854461eec.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 04:31:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797337869; x=1797942669; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+sUKG9D+iZgPAgAql0HGGWlo5yMKzQsDlme4/pHvl48=;
        b=SRW3bO1ns8Hj3mB00dP9WffELa4KCaFdWpD3km6UmLdZJzZ0lTEcLCzLGtXGjvRf0U
         z/oqZ2ehItJ+jq7s8NGd1ILnU4o8XCKp2yzxzFo0O8x3SdGXMEj9EZGVePbb41kHzBk3
         RH86FAI0wEeUFg9pG0VOIAP5htbXiactovA9yz39gfWjYW7tqJIbRI5ErWxshYQ+JD3B
         t5dF/iX9BM5kWe29S0k7Ns/LCKGGwgXaNqPxP2NXoFiEuEeN02zPPaxXruHO82WwAXdZ
         CaWzwoTyK+OwqvaCR9XeCTypFnZXa1v+mIZVxsmeWXQx7K2xZ4hDAMuUE3x5DTSvyjHz
         f84g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337869; x=1797942669;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+sUKG9D+iZgPAgAql0HGGWlo5yMKzQsDlme4/pHvl48=;
        b=uXKXGF0UueoAPlU0T/U4jMfEdKQ/1DoSzhOeRjONrHNF0slb8CRRcrB85Rx0CZfm8M
         Wjq/UBkOvbbaI89qg3hRV/Fbl5si/A73So1qYd0ZiULIR20WQnGx0kGHSajW2oBuTAWA
         SAO8GbMN2q7fWS3ih5lxEfU7V7l9Z9Az8tM4osYmzu+JB1VdOlkRegofxwMSIstwMvX9
         1FTHtvV2rHnFgZt5XOILHtrrz9DL6Y43QAVt3iUCGaQM8aZBRc1hnqMZWJ9CxPMqsTvR
         yuhEIUqB/Mkpygn/fC5tkerB3bXegmcRgAPMTPMJpAtf79auXjWXC3hQjgVbY1vE/+Ak
         E8Fw==
X-Forwarded-Encrypted: i=1; AL+hErE7zw1L/gP5G098eu7HezZ8Bc2X6n/w1b/Is4cXp0byY7HWP7fZCqogRKL2XOVyGkfm/tsAW08hOUOHaaGW@vger.kernel.org
X-Gm-Message-State: AB4q+uEoAyAcWS8JcLECVrnIBZQLJiZF4KRIYbPNMXlh2JS3ldYpP75q
	+Q/3ddiupIl8MdQnmYOrt/J7+5hDXjSsceWxAPHC+hwq/HUxN+FDGS0iiLysIsotCBXDNh2qTYT
	u0VCS312fpn9ly/nWsgsLfnPFE3QOlmo6PS/N+lNC08zKJgtbydQ8AgimmOEDV9zTkxSZ
X-Gm-Gg: AZFdTZfDT+XSzDBk7xBSaWPqYvmvFjlr6Sap4WKcN5ozU5j3MM9A8KoYeSf0sHv7bSf
	MC/3yfteb3OZMTRgQTTH5N9m8nmCJLmcpyxZC9PBEgRBDjQzxWp6YIiHY5ACQoKAws6o02tL8fP
	flpEjKu4FfsTp48Uq1QZcDjJczn9F36GkQ86/I5srzt3wHs+r/T7Gx5n2zuOFtoZXp8565LEpRA
	hgakJ+GtHumcx7zwN5Pxau3zYWV1HUAePfMR3BJOsVHqeT2hTttheEVivUsbBZU1fZ8z9JU8XNZ
	KQT9eirX8X6FJVatztZUZ7u2KPBoaY/VSeyTyLCuakQLvIEsyHYadahI4d79EaP3RRgd1xkheW+
	qlglLfze0VcVWtiL12aqExbIA3l1FZ6kkcKFXS0WhKKbcNO4HyP4Z4ier3/236iGLfJ9xzcULw+
	1bakxyKi+63f87Y4JNxLwM/KPawQ==
X-Received: by 2002:a05:701a:698e:20b0:1b5:3878:a9d2 with SMTP id a92af1059eb24-1b783c0345dmr1736768c88.20.1797337868522;
        Tue, 15 Dec 2026 04:31:08 -0800 (PST)
X-Received: by 2002:a05:701a:698e:20b0:1b5:3878:a9d2 with SMTP id a92af1059eb24-1b783c0345dmr1736731c88.20.1797337867916;
        Tue, 15 Dec 2026 04:31:07 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a59c5sm3943671c88.7.2026.12.15.04.31.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:31:07 -0800 (PST)
Date: Tue, 15 Dec 2026 20:31:00 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Sridhar Kovuri <skovuri@qti.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, brgl@kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: Re: [PATCH v3 3/4] arm64: dts: qcom: nord-rrd: Enable USB ports
Message-ID: <ayEzBAA7oAjBbyXG@QCOM-aGQu4IUr3Y>
References: <20261013-nord-usb-dwc-dts-v3-0-bcaaf3faae24@oss.qualcomm.com>
 <20261013-nord-usb-dwc-dts-v3-3-bcaaf3faae24@oss.qualcomm.com>
 <ayEwQDyMEHBOSlkZ@QCOM-aGQu4IUr3Y>
 <4aa62555-cc45-4d64-a494-f8dd8053fc2f@oss.qualcomm.com>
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
In-Reply-To: <4aa62555-cc45-4d64-a494-f8dd8053fc2f@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX7dx+/U5IP7bk
 QVU055soTkKalCvl3TDJ4bKXeidxdM6/4XyH3TKkigIr6B8x/lpjZ+4TS7Go8C5yInIt1AcIPKS
 5usCxTd8MYd2PPHiSfNVmBeMKvvL9Io=
X-Proofpoint-GUID: 6ZYQ1TLtrxPGih_rg1Rnbi_TJtPzsaBa
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b21330d cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=E3cW9c3PFCIBueLjEPkA:9 a=CjuIK1q_8ugA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: 6ZYQ1TLtrxPGih_rg1Rnbi_TJtPzsaBa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX9V19GsiRKYc9
 +DDQ/ydFO3ME+nG2POPY1OpvoFnx6pHO8A5cZ1whzkm2+0eClYbIesZyu2tfP1YCtgDLG2ylsMK
 5UCRc3yQZTh+9N7xRZQreGmRdRtXFNyhUFg2eRo5ua3dKU/eUghhQFhGql2dC71vY7EUNFph/97
 /+DDFZbdQDUW5yZ8cVmytEmePzsXdZEt2e28bbJDGudZeD82aAG48vzK3H+f8RIf23YcbzqZ4Ib
 CCnynucWn/SHBx/rKT/PlcPqOgLiU8WrY4WH27BANFxc8k/27aesyMNFe/kcnH67p09yfDqvZac
 ToATmIPgs2jiAUMfhCtbmtlXmdGPc380rRtCepuZlqKW9N3nXxrvPPeai1AJXTWQnOSqiuUJc0z
 uAEiSQNDNOdBPCokkEVtL+8m4fSd1NjQvaTaeqsOFrAg0mjEyB26Pds3wzkfTg0xSMoe5R0H83C
 CP0u+SugaJqVMJfVr9Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150049

On Tue, Dec 15, 2026 at 01:22:52PM +0100, Konrad Dybcio wrote:
> On 12/15/26 1:19 PM, Shawn Guo wrote:
> > + Sridhar
> > 
> > On Tue, Oct 13, 2026 at 01:34:48PM +0200, Bartosz Golaszewski wrote:
> >> From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> >>
> >> Describe the RRD USB topology. Enable i2c9 and add the two NXP PTN3222
> >> eUSB2 repeaters for USB_0 and USB_1, supplied from vreg_l3l_1p8 and a new
> >> fixed 3.3 V pre-regulator, and reset through pmau0102_i GPIOs 9 and 10.
> >>
> >> Add the onsemi FUSB15201 Type-C controller at 0x50 with its interrupt and
> >> pinctrl state on pmau0102_i gpio8. Unlike RIDE, only port A of
> >> the controller is wired on this board, to USB_0, so a single
> >> usb-c-connector is described and port B is left out. USB_0 is configured
> >> for OTG with usb-role-switch and its HS and SS endpoints are linked to
> >> the dwc3 HS endpoint and the QMP combo PHY SS output.
> >>
> >> USB_1 is a fixed host port feeding an on-board Genesys Logic GL3590 USB
> >> 3.1 hub. Add the HS and SS hub pair as children of USB_1, linked with
> >> peer-hub, with the HS half reset via TLMM GPIO 170 and the SS half
> >> additionally supplied by a fixed 1.2 V rail.
> >>
> >> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> >> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> >> Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> >> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> >> Co-developed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> >> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> > 
> > Hi Bartosz,
> > 
> > We found that only USB-C port 0 works on the new RRD board (v1.1), and
> > all other 3 ports behind GL3590 Hub are broken. Sridhar identified a fix
> > that is to drive GL3590 VBUS detect pin (GPIO 169) high explicitly.
> > 
> > 	usb1-hub-vbus-det-hog {
> > 		gpio-hog;
> > 		gpios = <169 GPIO_ACTIVE_HIGH>;
> > 		output-high;
> > 		line-name = "usb1-hub-vbus-det";
> > 	};
> > 
> > Could you fold the fix into v4?
> 
> Make the driver request the GPIO instead, please

The level never changes. usb_1 is dr_mode = "host" and the hub is
soldered to the board, so the line only stands in for a host that
is always connected. No driver has a reason to toggle it. So hog should
be a good fit?

Shawn
