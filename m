Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628498;
	b=WGZb+JW+GHbL7j2cFDQeLRAWmdKHKgT/BBDnrz2XwPxN0vegYpOrAlPfxRa1MxcPSXTM
	 pfipO+6vTlawuv1gy733j6Vsg0b8xJQUwvb1KLCz+dVZsqaHbs4XN9xddaCmNdNJ7xWsL
	 BU5XFJlOS4+NXjX86n5z2mVltimV8ILl79WbxijNZidhWwxwCKHRtvehzWL16aUuj880X
	 xZkwkkg2E3ygmgFG4e0KDDtGXqBY8qzX+snSyioXbShhU3O/AIYmmUZVPOjJ5a5xfP4ly
	 htmPNfSkkeADPBZ5dDcKrkKVli2mWzvXDmbAVGVxwxhGWUjHZ6Gv5NyiJZLwHAumo0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628498;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Sv9AA3zhy0VZZS7zFlnjAzFpibxrC3UId54H8SuPjgE=;
	b=QaRNlK0DFSGQgvMhlVPdvWvarqGDUX6O3W/2oewEcZhRK3BDVG9cRXjqeI+Qx7peH+Ir
	 cwYZFfceZh1bbgwSEexHC4F4aLE/IQQU/AIb5b9W0qIQo+cxOwLHeXW6EgHeiukC+ctO0
	 iVm8d7OZrIqP6uhKkGz/hkCF97PsZ2WSTEZao7jouqaG0phCNRiA2ZGbx9oQMv2CIVxzz
	 1dUQ7j5VnivVMZyfgzwAct6BAkeTFLrqqfkgLS8ZCV/N0Wn681uA0aFkBwnwRoKbOuRYK
	 7kL2RNMjr59CQTKoaRS0Cc0xgLwm2v5fJ6e3TBYbmwwBEnHkXeCNBaFO+xAB+wN3oiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UNz4XRNn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZAUTt7O4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 092B3606A326
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 07:28:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 092B3606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UNz4XRNn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZAUTt7O4
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76k5FC3655908
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 07:28:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Sv9AA3zhy0VZZS7zFlnjAzFp
	ibxrC3UId54H8SuPjgE=; b=UNz4XRNneQBi8G5qlQ5fc57Y49qG35IM03p40GAC
	ukqfFQua/rnHAqDYEGvrLubaklZwtQ2cXISPynZcHaZLKBXbniNt8y/XSegnA7Ho
	OWe+xLMxXlgGAvxvt13TaCdRWDdV2M22AqxHgYZtHCuvluQ4EnqgsMIBeHsitYqm
	75BBE40oh8HZEzp+oZFDJBI4anMwzCG9z5H8YM9F38nBdZnCiRLzQ3EsFbFP2gMe
	HlRX0eWpQLco0o2iqZPgTnsbv9pfF+NA3GH6RvbWJsFyw0BjppYl/8NsriQcA4PU
	EepCpQE5zCjmsJq9nrp0JaJD1FQOAHWUtiMe3BtMdVFcgQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbmwxcne-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 07:28:15 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-387504b29bfso9332693eec.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 23:28:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796628495; x=1797233295; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Sv9AA3zhy0VZZS7zFlnjAzFpibxrC3UId54H8SuPjgE=;
        b=ZAUTt7O4yLA0l9ms8qHKq3ldDJTn9tC91bgT6OovxQuQhk0pLQ0ispNSAn1vKLJuIn
         Vp8PLukvwnodQzVBV8FSb6gHOZUQwR3YB5GN0nAxtehIHtogbzEFIfIcuI9l7gC1GVrR
         1DkF8N3wOv4MnD1iLsNMNA/CvB2zrdA6mXt1DWPBXDyhtrlqS6gkFeXBx+3e/At5Qv8g
         vZOsnhpNyLE+jCBL3KU2fvN234kZ1B1DCMZoA7y9Rs86/sTX+z9vk//U+E4VhvyvHXQP
         lCMDN88SsHYyioM3fAL9CUrzxupUwOWSWwiOjPDCOrIEWJoA4QX6WWnmyc9OMIq5D8M4
         u+Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796628495; x=1797233295;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Sv9AA3zhy0VZZS7zFlnjAzFpibxrC3UId54H8SuPjgE=;
        b=Cg339U8ARk3oqefMURJ8ImE1gG6x1Ky83vWvCiwSkcrQmcTASy8lAvh7D+YGPq9m6z
         YSpx9t1bZalfzsM7Ol0jeUJJkFrdOZ+nmyEuhmCdUBGHlyVL2KzLbscdnRCqrwVhfmF7
         IiKRO9oo6j/YgaSdey4S9gJvMlM4Yg4Rrb1oprAUfm5VTJEwRMe0wlLooW+hLmyQfmq9
         StyB8DTdQT7J95ibHL28Q8eeh54TqOL/Ou94nF7qOw8H/IxsMVQPZYSZxMRu3jH/st3L
         07LL3cddxnA7vrFinXmdmjiqiUrZxeNGqTnEr89rfzBQnOg3drL6Tix4OTxO8Y+il/iG
         gQ1A==
X-Forwarded-Encrypted: i=1; AL+hErGn14ivxSR7K2313o4S0MaUrzLxeDxko/SUDI3mllyo7sG4eoYpJxVN7uijALTEXyWkmkjJOzc2curqwazk@vger.kernel.org
X-Gm-Message-State: AB4q+uHWJd4Ub+0x9YbDRzMIg6z53HWb9FO49tlr2EksCP+l2DtD4GiK
	xzpservETd5OadsfrmNyT8NCyH5m3TYxyWa0WPN6532Sgu1zjXC31EUVtiDNySZAydhxNN+0szv
	NTWu+29XU5Q9SD0vi3iq95tob0tb78MqLjKnu1aNjKVkfLFuMy0563ryeruTY033NveJh
X-Gm-Gg: AZFdTZevKkSFd/6Xk759+DDa27IGAVfQiNY5oG9o91ZQmhXLAYYe99MQt6U3a6RuXz0
	V9DITpjYt0aCJQ3bg48gNk7ogaVRnisHml6F1H3/kVEF+H0Cb8nEXmd025kYFZjv6T44pPJtsSH
	YySA8PqGid+unfMk9pRTmYkFQgyoHuj/5cfLF5hnViQA0qCjxC5jQWqHavIMypGORKplVOK0HwX
	N3Cud3/WX2Jl/gzOoJ2uvxbbWK1cS6ho8rbNtDkusilzN+6di/ieaOnStZLcWhn9TRpyeXDBDhi
	krpj58q5LY/YidzSpe6bxeZgg8v1tsPKHl0xqsVUWIlgV1nBCNnVqUgnGLDT+qk+VlfY48n+PSC
	deWWOndbYGSrJNK7KVTBUnfaCY61KE8wDNUZjBoo6SA4YWcgog5OSw3EBNRzeNSum0gga/HvoV5
	3YmPES+PGiEANNfZUH8EF8xmzKMryFlTLMdtovok4I1ChkJ3PNoWp55rz16NaQAj8hGg3v35339
	o8WJQ==
X-Received: by 2002:a05:693c:41d6:10b0:387:4fda:8134 with SMTP id 5a478bee46e88-387521b1308mr9891598eec.39.1796628494765;
        Sun, 06 Dec 2026 23:28:14 -0800 (PST)
X-Received: by 2002:a05:693c:41d6:10b0:387:4fda:8134 with SMTP id 5a478bee46e88-387521b1308mr9891573eec.39.1796628494102;
        Sun, 06 Dec 2026 23:28:14 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752204591sm45779844eec.21.2026.12.06.23.28.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 23:28:13 -0800 (PST)
Date: Mon, 7 Dec 2026 12:58:07 +0530
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v9 06/11] arm64: dts: qcom: ipq5210: Add ICE support to
 SDHCI
Message-ID: <axZgB0dpQwCL7/vr@hu-varada-blr.qualcomm.com>
References: <20261112-08-dts-v9-0-c34de4f78fbb@oss.qualcomm.com>
 <20261112-08-dts-v9-6-c34de4f78fbb@oss.qualcomm.com>
 <cd7ac742-3493-401d-848a-774a6dabd916@oss.qualcomm.com>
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
In-Reply-To: <cd7ac742-3493-401d-848a-774a6dabd916@oss.qualcomm.com>
X-Proofpoint-GUID: -1M6wXBPJW3XFmHVABxXia3KirIK3uwN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxOSBTYWx0ZWRfXzFzEWbzlXsDq
 n+d9WaTxY3ltiLLvzZW45J4Qax5H9kMKdf9MNvgE0eYG5aNPtqlc4lNVw59Cxl/8MCg9+Est5CS
 NmILFTxGZk2dZFWcOm5tPhfTgzQCLAE=
X-Authority-Analysis: v=2.4 cv=ToJzFzXh c=1 sm=1 tr=0 ts=6b16600f cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=3BPsebmTSuYZv4fleqEA:9 a=CjuIK1q_8ugA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxOSBTYWx0ZWRfX9lMX0TLTDl1q
 0bZBi1tHuchrxTsosGBcc5BeFvMni9J3wPWRQ1n9Sf9shEuAA17ZSnkRE1u1bYj4bmiSeyeL4j1
 4kI5T5z1ADBKB8rlaJp9u4oi3ip4puGqMw58wIvI05juPkjrLIijwE3tAQGIHaV1tRp5AYOCv43
 sCvJ2BQl9sWyTER+uOCJhHQQfg8NhGNT75wlLVVTKMYSoXQxouR59QrH/Z7MzpuAJaijTD1SLbi
 ih5mtrRdBV42IeKBfsxo/TRRN5/O7yA8WljxK7En8KtvNLArDoofzlA47NCGndaTgZhX3qxY18z
 nLCQwM6nJ2v7tX+ErtE3A6CY7u1X6rJi0FcT9Fzg3st7iKssUvxM6d68Y4ONNxT8blvxtTin6sj
 PJtAvCbAz1gcDMnHhM1mL1F5nvsOuxEfKY24EWkTfTbKqajy3T4mA+uWdykGavehFprgCwfsTZq
 2m/D9J7TbQMJsJlWOtA==
X-Proofpoint-ORIG-GUID: -1M6wXBPJW3XFmHVABxXia3KirIK3uwN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 spamscore=0 suspectscore=0 impostorscore=0
 priorityscore=1501 adultscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070019

On Thu, Dec 03, 2026 at 03:01:57PM +0100, Konrad Dybcio wrote:
> On 11/12/26 5:36 AM, Varadarajan Narayanan wrote:
> > Describe the SDHCI ICE register region and clock, and enable CQE support
> > for the IPQ5210 SDHCI controller.
> >
> > Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
> > ---
> >  arch/arm64/boot/dts/qcom/ipq5210-rdp504.dts |  4 ++++
> >  arch/arm64/boot/dts/qcom/ipq5210.dtsi       | 26 ++++++++++++++++++++++++++
> >  2 files changed, 30 insertions(+)
> >
> > diff --git a/arch/arm64/boot/dts/qcom/ipq5210-rdp504.dts b/arch/arm64/boot/dts/qcom/ipq5210-rdp504.dts
> > index 43cdb981a4ba..aa8b37d837ec 100644
> > --- a/arch/arm64/boot/dts/qcom/ipq5210-rdp504.dts
> > +++ b/arch/arm64/boot/dts/qcom/ipq5210-rdp504.dts
> > @@ -22,3 +22,7 @@ &sdhc {
> >
> >  	status = "okay";
> >  };
> > +
> > +&sdhc_ice {
> > +	status = "okay";
> > +};
> > diff --git a/arch/arm64/boot/dts/qcom/ipq5210.dtsi b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
> > index f3d688fded80..267255d2980a 100644
> > --- a/arch/arm64/boot/dts/qcom/ipq5210.dtsi
> > +++ b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
> > @@ -164,6 +164,14 @@ opp-1416000000 {
> >  		};
> >  	};
> >
> > +	sdhc_opp_table_300mhz: opp-table-300mhz {
>
> Please put the opp table node inside the ice node, as a child, so

dtbs_check fails if we do that with the following error:-

arch/arm64/boot/dts/qcom/ipq5210-rdp504.dtb: crypto@7808000 (qcom,ipq5210-inline-crypto-engine): 'opp-table-300mhz' does not match any of the regexes: '^pinctrl-[0-9]+$'

> that it's clear where it belongs and doesn't pollute the global
> namespace

Shall I rename sdhc_opp_table_300mhz to sdhci_ice_opp_table_330mhz to
clarify where it belongs?

Thanks
Varada
