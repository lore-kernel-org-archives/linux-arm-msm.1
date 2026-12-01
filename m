Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796132308;
	b=KRqDl6fIIvaYo84/EYp0B7RJOjeQlDcdtzMNEcgHReCjwQNpe+/ji7vMNZGFxdzX/fxo
	 XzokCQKA5ocMi3TFxEg5+qloziZKIkbHvKjmPE2md28b8oqfYrbnmtCoyOXJSVr+peg2h
	 X/YHRxx9AXv5m6PuUXUfWxhMcSo1/bvGoFNTovRxl2M0jkHiITw1msgMVEYol4L/OT/hV
	 ZjguvfoIdzDDmHul4eJlFizv1BrEYLbWLATodmgc0L+aekf+JxzDSuQqxwryZtsUtIXOR
	 dgtkSUnhic0WA5pKPJANOlTgptBQQ7I56Emsll2ClZ6Ng9ZPZl+ML+JV+Y6TX40Vo7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132308;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2bvgc4aRQiy7UfnQ2Q0dlWIy0IYKyrFoeE5PeS+Biuw=;
	b=YZLlv5XZYrUqN6lP69CYSBUKuwZsmKEPQDC81wG+l9V4G6SFsTilfn79JKh9YNtj+pOK
	 1w0nJyqFXekWzv9wcZ7i0SnGdYWKWqPy4dWHdmjrhPGzRVRwrnxs3Ec5CAqTAsSzzjOYe
	 bgXzX/DQX9rzAlXMRF/BwugV30UQTSk9vs8cehHnVPmdBfq2jieMsLjGt1XYsZT3sMBHk
	 zAbnUHQrx5Mu4t+uZu9oxFY41IeoqtDZpC+XMIFUogZRTgIbyPXEFgDe9JkeV6APviUXU
	 3/5WgheawErc0phB0YODaCuzW3b8JfRvFSgGeEocQtvGJMFkbjR8jjBpIsQjnlMO39w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NHbjSHhh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y6NRY2rJ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57EB0606A320
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 13:38:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57EB0606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NHbjSHhh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y6NRY2rJ
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1WLf1826093
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 13:38:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2bvgc4aRQiy7UfnQ2Q0dlWIy0IYKyrFoeE5PeS+Biuw=; b=NHbjSHhh/P9xD4B6
	ym+c3vggpwO8PBewKOdRJ4UDs2LyCQKnjuGzLDbYtcfMxWM5gcJqDbINXUgJDVqg
	4eZS1r15pgJ+PTBsGhjJxMPmHJE3PRw42eWFblhGYIQPB4UsGbV/RJ8/sCLCD3WU
	nz0rsWLks+9hdi8JlOJqVqNcFbW1D+SuAuQjJeUjePt2KJZvZsz/AQg8FlMqxyD/
	XqKtTPMyKFtbto593FoAQ6LYoHkb2jgp6vv+UJ0iEac85NNvdkFrCgQsKrP3eBxp
	vsFEjqVprFAQ4FtThvDoCO5qE961869qf7RwiIrdb4XWdwEWSQrspn3PEckwejdo
	Vv2fRg==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qn4t33y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 13:38:26 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5ecdc7807f4so498225e0c.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 05:38:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796132305; x=1796737105; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2bvgc4aRQiy7UfnQ2Q0dlWIy0IYKyrFoeE5PeS+Biuw=;
        b=Y6NRY2rJJIoYc9vDlVFbzWXK3bDXSwVePB04vChfEcx0MCnfUsP+szYwREyB6ytNa4
         cQB5iG5uUTyIp4HsQWLliYyyPE3BRS/zQopDEBijtHdDxIL7DK7B1TdBLIFmr/UttUKG
         LUXwhzzRILKwIt2VjAwYarJxpRfAcXj+5ysrilWRfOBYW5BhHOT9EPr5gHG/navSjCsU
         ekkZ00HI5v9CrGNTcaGHdeH3UW86PoOgtJHNYpIUz2HfFm3WziVLIlRv8Ba4WeTFe5ap
         3RZZ/b+Pa2HTP10fGU9wA+zTftDVM3scNY00DjigMO7tTSXrPhmRgF5S9iIX+pWxyxOb
         ltjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796132305; x=1796737105;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2bvgc4aRQiy7UfnQ2Q0dlWIy0IYKyrFoeE5PeS+Biuw=;
        b=DwGw2UitDbExN2NPw7Frl2zcn+X2ezK/ej0DQs9QUZ3gkYOr2jb3t2EeYWbukH0qOt
         TF9QExAUOSiVnG+ojOfpVaIvS/VsUna+J5dQnNTaQeQC+ZQpf1ZcgviFSNpvbTyugxIw
         7mmPgYYGDXHCBo/zFui9apLNQJqDIrcCH+kN4CtrHe0bLZ2Rd1P/jA+HxrQKyeMjFH4R
         y4XNPOe+5DR8++04tCX+1nSttV5iwakNt9VDSREsy2RI5N8YTP8OOLSZjZZ74DcqVTI7
         ldMwFnvfqVDXD+ObjK2mCmsup02mDOqwwF056UmBEPAurLGW7jRuoySLdSL9P8Edvsh0
         44Uw==
X-Gm-Message-State: APuU4Z/VeViCuNQ9U3gYnV+ugUbARqwAro7kvHb1dMYrauAO30/ukRwz
	BolvLd6i6i2aM5+Ak/jm52GzaGQwWsMySeimqWch+XAdeNp5apOw7SDIM1hGhEVJrhtPaI1AsmQ
	eNSTQDQDJkFyZYKKcdqPEldUlcb4yyqJ3VzSHmD2Y28zoSHWXUqz1eLsBftA5MlGJ4kiO
X-Gm-Gg: AZFdTZdWwOLlh4zyFKJc2CRHh6uvCh4dmkyV9cUVwS1LmZW68RprgBu3lvMFX2dnWfn
	m9iFwvw+Lr/HTyxSiOm3YJSfqXnBpDkKfWEmwEd4DPcGwa4f0vGiOB3eBtFnmLiNMXvV90hwgcn
	HWwM7+vOKeG95uOE3uNMXZtLAPNy3njxMWTuCQ+w8uDO/p+wePah8hZYLx96qHV29GrpFM6giJO
	Qi8VQUfxkzl9JypT1R91yNR90XD0z8oUyyCRx20lcv4JjpW3ZVJXvd6+gQ3NYpMpABtwHa7BEOt
	bLT/5zGPomKroCMTjN5OWFyZOTBA0iexATACZ/0onUpvvFioeCAunwSM/SiuDTSX6favnpkLVrs
	zMqkUHzotrVJ05uFDCIoyN9uZ6afTwy67KUZ82wA8Ho/11ujVmFyhOEem48M4d+6XHwzwuA==
X-Received: by 2002:ac5:c00a:0:20b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5ee8af8d7bfmr28359023e0c.5.1796132305304;
        Tue, 01 Dec 2026 05:38:25 -0800 (PST)
X-Received: by 2002:ac5:c00a:0:20b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5ee8af8d7bfmr28358977e0c.5.1796132304851;
        Tue, 01 Dec 2026 05:38:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afeb9bfsm1247826166b.74.2026.12.01.05.38.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 05:38:24 -0800 (PST)
Message-ID: <75d1ccd2-76b3-43ce-af01-92ab0f7de459@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 14:38:22 +0100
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: Add HP OmniBook X Laptop
To: Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
References: <20261201-omnibook-v1-0-48e94b2e4414@kernel.org>
 <20261201-omnibook-v1-2-48e94b2e4414@kernel.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-omnibook-v1-2-48e94b2e4414@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1NCBTYWx0ZWRfXyOVgUOHbQm+G
 QSygbBAzoTpCHQCijgCmIRvfNV99ElvKD4cp4/T1oMbcd75s6FJgyPdyfL/5S1+4c3B3/Z64suY
 J0u9gHZsUPnpqCXrHjdfYvejakpjVc2eAlHAAjaQRAEbD4L/l5ZtHz21hvsmQIGw94ifsYEaKm9
 N2eblWmGaMg95YKBcaZrQ4x65qKstukr9iAw30XxPh9Vba5GXgUGibwrQrl4vfVJa1R5H7jL05Q
 sKfXUtSdZTePalMuYlUuod11o46gi5+M49u+O9IoxW/jJPBwgESublzS0/ANwr3QmYX/UTogRu4
 jmmn8+uGk8JgXdDzx/I2UI4f+k7EuRpggeeREWEhseqrobGUR1ZKQUJ8rq6TTtMMi5vF38hMKNs
 whO+G67yQU55414fM9cdtn4sqnThQYPZz5KaL93bo92lmAxbdJT0/CFFkCnYh8E5fW3jIg6uje+
 f98rqYA6OO7T2e1Riug==
X-Authority-Analysis: v=2.4 cv=JoBkP84C c=1 sm=1 tr=0 ts=6b0ecdd2 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=2rQfe4_4NLDhh4xkEIgA:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1NCBTYWx0ZWRfXxEvK/pcrualU
 DlbPiQ7mdqkfsWwoe8fmK7y4f9wfBs3x71iAOGB9xuo6svUHH0KKvSO3wobbgLuwwt42ArErOBF
 dYDRVY2VzbhXWglvk4sEHar6ZRtZVko=
X-Proofpoint-GUID: YbV0YXlUwCFTdlnGgwbpRtjhI_o4GTAz
X-Proofpoint-ORIG-GUID: YbV0YXlUwCFTdlnGgwbpRtjhI_o4GTAz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 clxscore=1015
 phishscore=0 suspectscore=0 spamscore=0 bulkscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010054

On 12/1/26 7:33 AM, Manivannan Sadhasivam wrote:
> From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> 
> Add a device tree for the HP OmniBook X Laptop 14-kr1xxx, a laptop based on
> the Snapdragon X2 Plus SoC (X2P-42-100) codenamed Kalambo, which is the
> 6-core variant of the Mahua SoC.

[...]

> +	vreg_l8b0: ldo8 {
> +		regulator-name = "vreg_l8b0";
> +		regulator-min-microvolt = <1504000>;

This is designated as `vdd3v3-supply` for the repeaters

[...]


> +&tlmm {
> +	gpio-reserved-ranges = <4 4>,   /* EC TZ Secure I3C */
> +			       <10 2>,  /* OOB UART */
> +			       <27 1>,  /* TZ trigger  */
> +			       <44 4>,  /* TPM */
> +			       <139 1>; /* TZ trigger */
> +
> +	edp_bl_en: edp-bl-en-state {
> +		pins = "gpio18";
> +		function = "gpio";
> +		drive-strength = <16>;
> +		bias-disable;
> +	};

Please re-sort the tlmm children by gpio idx

[...]

> +&usb_2 {
> +	dr_mode = "host";
> +
> +	phys = <&usb_2_hsphy>;
> +	phy-names = "usb2-phy";
> +
> +	status = "okay";

I think you should be able to skip this dance altogether, both
mode autodetection and HS fallback should work nicely without this

Konrad
