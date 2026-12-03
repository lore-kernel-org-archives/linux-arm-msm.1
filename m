Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302637;
	b=eaRqaTB0D03ig2olw9mW4vXCDuLzywqDOn68pXOEoIY6S0f4p+hwjC/jGc4MFFiNNDYK
	 rmVrJCVsv3oTQ2h0IOmfAzPGuPZAvtjwVzkVblJm4K1jkAgPQDP9/LQPSLFAx4vZdvdoD
	 Ldsyc5kDWPJgNQCljOFVaO4zV0T/ERE4TwvtZvdYpXzOqNpT+1DOc4rB2TtdkDcj+Oh4y
	 anj7itfXFsGwztQ7sGM4YBdFSxmwjxqGqPcvFngfbfMhLl40MevsXF9OfsqnmNAVZAZq0
	 6s8XSgCkF+bfKuLwAGclj7HkDj5cT6qypULZT+0RrRRwaT6nZibHLhlsj9VgrlOeOuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302637;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UlNFp1/WRg8fBN34xljPblWJc9sUbGub1ldzf9yNVog=;
	b=yhqrNstwgpn+inHxjyIQbyrT0rYZ6r3i0WlQd00vwOS3aBv3HGnUABt3QNE2+v9dQJPW
	 JPBucl/c2iiqZK9mPjnwQ4QRDmy0Xkd/JOnADsv8an33A3JhRSKS3qs1QwOscItVDndF5
	 GAgWfsDXLPARcBwPtX+/mfUvDs+8S9MHJY5RLfK//kdoSBEyFZgQSXHVfWxqdR6lH/AQl
	 rnS2XVo0xmlwfpwkbxrVjPRE2gmKYai6e359d34PqU7NWAH9t0+5uCiHIa6fR115vPz8z
	 vKHGVfO7sFffk24uS93vsusJk4UL6JDildq++y9r3U/mtX7u+ghGFbKRR8ykoLQXMOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P7FCN+oT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="fY//BYMj";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 626DD606A332
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 12:57:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 626DD606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P7FCN+oT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fY//BYMj
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGC7K1683744
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 12:57:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UlNFp1/WRg8fBN34xljPblWJc9sUbGub1ldzf9yNVog=; b=P7FCN+oTfhlSnOY4
	YsLETY9MNgNLLpZ8D9zY7c5EZccY3tmO13Z/gev5v0gkhiopsmAseipIO8vBQ4ST
	XCPVEiyksWmWsddLkd26aj7uQQmOarlLMWOU80u1CbQnAIKC+lhjtouI9ooTDtzM
	fGWLYeOUfsnleyJECfGUgc7lAMVowqNsN15wa0KviBTYw4JLEACPrn05P4axSCmx
	wxUYCm0wUncefJ4rEdtYCpoMs8Tg0v7WRxaC35mKnQsxY12KGN6XISIqrbvziZCs
	hdjmSwQR+UbG5Z18OVGFJzlejWTrbIgWhiXVyaflp1bU4JeljmcPli54NVcHFE7q
	tQlFpQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6durnfr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 12:57:16 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94a39a014daso52398485a.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 04:57:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796302635; x=1796907435; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UlNFp1/WRg8fBN34xljPblWJc9sUbGub1ldzf9yNVog=;
        b=fY//BYMjP24TBub+G2Av9jIqllfEyLvo4EVNztKkZhp3gmRCbvbVZCTvzIUcOLjmMC
         U/bjj/ckW/eDO8QlaPu9Hhp+YQieL9IiqckEQNdF6m5abGsC+UjBHi+Ez1cjeJM77g/+
         XsrcKrtxk41mNEcKpCcupPG4Ic+LTM8LoIyy7zNmLba4CntbMKEPLEAGDHh1VUuaTAbs
         knVAjung8YhjJwbKmghHnUtQLYG+n7La0oSVqPHqUJRnemz4BnAcss0ovY0wzVpbIDaZ
         lZW0kJ2TyqKx33saUSmM+r1RzF7/6iG+S8x52E7BSZbTDweBoJhJRij5dbH5CqqgWpC/
         gPNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302635; x=1796907435;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UlNFp1/WRg8fBN34xljPblWJc9sUbGub1ldzf9yNVog=;
        b=LB8RgLmf/yqlxyyq215mXQ1+AejmK9LWLFgU/8Sq+YTr7bejwt2tqNs4g45y+d9lXg
         O6KIpoJd1ZBB+tfDcgkEjiAAbBL4H8C1sA7HaeJVXr8oHxYzlPPXv+mExMbMmUMecF1R
         Kqbnjmanlff5A2cZrBjL+uwqjOZ5PHFoe/RImuFzy8asT/nCxu3vJKftnrqGb4ufHE53
         YuW9y8uFTuYZTL9zX7VZ1YnWLjA9nk8xgbQKxXH1EYkuflglo5Y0PHfAVgXZxicNGRK2
         TH0B7/D3FgpRo50QNdX47FD/EI3Uk5c1dsIe8cdhro+mN4YFUIPfW4QoBL+ri5PkHa+J
         +rMA==
X-Forwarded-Encrypted: i=1; AL+hErGM1UnkzRIgB7LB7DQbC3NnksfKHZImwOdNT0eB6aZCwnJ/fkY2ACxB3HAfPTuhrVBrPk/djHi0LF+G9fjr@vger.kernel.org
X-Gm-Message-State: APuU4Z+MBymjSxKWNdOPNmsprxeCe8DX5YegQv+qpO2lYuEu7UZqu4hF
	48U4QVwp7+rSE4xYPN+AwZVl9tFqElMrOUsuFQ7iiWOsigIqtmXI28qPFPaY+dnWseAHb/YpthS
	MQQ7z8/MbMTD5lL0MNUBWo7JUemeKYqmIPJkpYwOw0DFQNBt8wnyrBa6hTG/Be038o8mg
X-Gm-Gg: AZFdTZd5PAhnYHuURuomXttuupGSPwmM+lkpxRkN3g2Rfe2hs2U2DBPi643cDQ9pwvm
	2R1FOAlBNHJLrmLoip7Fmg84GXeSaZJLR/3jNoglKJTRMji5qpgU1Iy2sPRCQrG63vEIJGOfltC
	md4Avf0h91Dn43N03lc1a58SBl0FHDIcfRmZ4yoK4/EDjLr0DNFuTYvPRp0cvcI1wdQwgwS2t4u
	P1Hh9SYkSpcSep+xTQ2ZteQtxKtUA0uqOuJQ8AZPn/yyO2fAIKq6dz5u9WguXGeau4dSQEFcXgN
	H5xxPIz2uvrxU8TwHlOjilAMmr8owc5O3/AL4sYMwMxewlLvyJGRlzGnZ6L+8vaQnrWyxsPjjId
	1ileSzckgPAFHH4dw99BIDytehc6ffb5A4RpgRThNosWhViclmuJSOg7qbfN3cjq0sN2CgA==
X-Received: by 2002:a05:620a:e03:b0:94a:26da:35aa with SMTP id af79cd13be357-94a746b6ee5mr241678785a.3.1796302635439;
        Thu, 03 Dec 2026 04:57:15 -0800 (PST)
X-Received: by 2002:a05:620a:e03:b0:94a:26da:35aa with SMTP id af79cd13be357-94a746b6ee5mr241675285a.3.1796302634928;
        Thu, 03 Dec 2026 04:57:14 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae6663esm1460046166b.21.2026.12.03.04.57.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 04:57:14 -0800 (PST)
Message-ID: <a538146a-b72d-4930-b223-3a9d470738f6@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 13:57:11 +0100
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
Subject: Re: [PATCH v3 1/3] soc: qcom: Add pmic-gio GIO framework driver
To: Fenglin Wu <fenglin.wu@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: David Collins <david.collins@oss.qualcomm.com>,
        Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org, linux-rtc@vger.kernel.org
References: <20261118-gio-framework-rtc-driver-2026-10-12-v3-0-52d78a8f43ee@oss.qualcomm.com>
 <20261118-gio-framework-rtc-driver-2026-10-12-v3-1-52d78a8f43ee@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261118-gio-framework-rtc-driver-2026-10-12-v3-1-52d78a8f43ee@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: LM5QaCWLLo2fZxGGjkCFllRgvstby1L7
X-Proofpoint-ORIG-GUID: LM5QaCWLLo2fZxGGjkCFllRgvstby1L7
X-Authority-Analysis: v=2.4 cv=ZsJ4uN7G c=1 sm=1 tr=0 ts=6b11672c cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=HUBsdQqwCrYbS5pXLCAA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MSBTYWx0ZWRfX/097ksHuCJ70
 SKBNgojyqxL8HONZk2GE6kqQFztUMkIxwcSS97t56sklgsJRE0cC+qVYpnYnWxPXoPcDLCGjrYD
 WJJvU+skcuhMvcc9hMdjT3aKhAPNjyOdnQFc4wMrNOfm/LWWFnI8jr1MJbVL430iuCJ/7rqrTbY
 W0hsvmj8x5IZsbq1BkKx/6wKVZjL4gyCdsx24+yCieR2cZAkookv55cCz82M0jPw4/BsXAPFZpi
 uxPu7diu9/A6ywEhDQdqE8kfB3kCxXFeHIllfr61NLN+skfEKrlD/y6F9Q4n3pi+qhv80qDL8pZ
 J9yNGu0/7hCcXo1XGcY8cCD6MP0763Iq9kjTg/nmq9xNNBt4qbQtqjc7g0DUMwVk80sShPK1KAt
 mbiW0f72EMUnIPZOW6cZ0HCtIEinHwNNf2SoshA+cU61MPmT+Z1XRiomXvi4AIDuVIgJj5uTepi
 Y4QttEAFQHEftCVd9+A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MSBTYWx0ZWRfXzzsK6pF/QI1l
 lkv/IW1UYHHVjjgWc9XrcPg0mC3UKdkHCWsp3lN4Jd3fysdv8Y4n8Bcq8IxV+ly7+Yc3jGN0JaI
 jmhk3+ZFZg8lNAItG1WBTMbd/Pi+GPY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 spamscore=0 adultscore=0 malwarescore=0 bulkscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030051

On 11/19/26 7:55 AM, Fenglin Wu wrote:
> Qualcomm SoCCP battery-management firmware on Glymur platform
> introduces a new interface which is called General I/O (GIO).
> It exposes functions through fixed-size register blocks grouped
> into virtual peripherals such as core, battery, USB-C, service,
> settings, debug, and OEM, etc. The data blocks must be accessed
> using block-aligned transactions. It also generates alert
> notifications which could be identified by a pair of peripheral
> and alert ID.
> 
> Add a transport-agnostic PMIC GIO framework that validates register
> accesses against the common GIO register definitions, and exposes the
> firmware register space through regmap using transport-provided read
> and write operations. The framework tracks transport availability
> and notify consumers when its state changes, and route alerts through
> a virtual IRQ domain while retaining their payload data. It also
> provides a group of managed helpers for registering GIO transports,
> state notifiers, IRQ mappings, and auxiliary consumer devices required
> by the transport and the consumer drivers.
> 
> Signed-off-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
> ---
[...]


> +struct pmic_gio_irq {
> +	u8 peripheral_id;
> +	u8 alert_id;
> +};
> +
> +struct pmic_gio_irq_chip {
> +	const struct pmic_gio_irq *irqs;
> +	int num_irqs;
> +};

These can be private

Konrad
