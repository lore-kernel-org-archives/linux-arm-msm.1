Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798489923;
	b=EVbXYngDbnT3+t4rSG1I4hYtzr/PcDP2ODakRxF/WWsUPQo18kLmvDWbYzmdHfCP/m9r
	 whFyuA0/Ib2TgUmAgwaOcfIli6s9HQM6LM6dgE9x807/ZfMtHlKvm/0B5MCXBP2nB6EXB
	 oy7bnVsRRnLN7QqBFB7diOm+woTdNqZD6w0lJTKjxO2GSDBXsrPEWYQ4gl0aD7m0omlKT
	 tNjpbYnYqJYbfEdeVadWksAxmTRgWSdm9zJ/yoOw8anKL/ezV9KzQqxQb9q5RWR97J5hE
	 eSC2DEIf01HgvFwA8b372SfLkqn8v5y8eKW72sKM9wUuWig2dMdQWzmFfw2txrwSNCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798489923;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=p8e1lZ2FA3l+2QoPVV14F26OqLTpNfoAZrSZ+7AFkDQ=;
	b=CSBjI1iDgG9bVpLtSvqulAYwpC+iEOuRQx6fR5KlkoOEu1GnH/nMdu4RwFpQadbKlS5O
	 XrZGb9qLbrTQ0/NVLR0DAUZ/y6jnLBXR/7UOZOGrYLWSh8zvGHAwlkngtjrwKnMP91+dZ
	 tIlYOl/WS35y+X0or4zi6uXbaJmgc6iSMLOhDe6hz2Jr7RnHVPBhMyecUhBVMrAy6vsKX
	 R3sz4xuqraN05anJhKwFwNc6CPuzNM6vLn/SjRjfp4nQ5M0tNIRdnDBRpAfooaxcvTyVG
	 f2H0p0Nz3t5X0zFQ+Tb0Vjiv2y7zvkGyg5v4+mNfdjqtDe1TxUYFX/b8IiyjSlZEySA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LJtH7OaM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QkJcz0QZ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FDCE606A682
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 20:32:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FDCE606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LJtH7OaM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QkJcz0QZ
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSJpkeq3680343
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 20:32:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	p8e1lZ2FA3l+2QoPVV14F26OqLTpNfoAZrSZ+7AFkDQ=; b=LJtH7OaMHSVcvwWK
	sN9Dyj5lc00c9sLgGcR4tC0mQfT2D/ewaN1ymanijUiOcK6BRkYicMCNQgQzy3H3
	gIrYnu06PSOiRDUA2jaYFlRqTTWsFyt/Z438ovjLBKye35H2ztUK/bvv073/vXRL
	REGzSjLVm+Rd8Fz/JFoC1WR4DIr1HWMcRFGYiFB/E+FA0mOnlV5q9JbWoFTS5J7C
	PoGL9l98+4e1GbX17r+NQuEeZ9Ro81XEl+imWe14FTV1rpak4aw4KBaLqQAw61mw
	Jtx+ALqskIWc2iYAOxLx33ajNHrIR9adgWWlNgdh80pEsTSYMua7Quzlxo/rrHPJ
	elGBPg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juwstr5je-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 20:32:01 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9547fb7cacbso1132523685a.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 12:32:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798489921; x=1799094721; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=p8e1lZ2FA3l+2QoPVV14F26OqLTpNfoAZrSZ+7AFkDQ=;
        b=QkJcz0QZ91Bpe/+FvgGeLDpO0xCgn6IVBDk2YJZYXPnYOF+5nL5vWP9dclFfrZ39+2
         SRpIlR/xecwtNrS3/yQb3tsfXZ9u5p7BeFzs7DM0CKooBx7aMouT1Ew3wOWhN243rh4D
         8/iFsK1CdGR96UOT2BNLzG7PMtMtdwCHtrtd1a9gti13ZjSKV+7GqND8YfRYsqh1hN3U
         4DITv0xiXBH/NBKxbqVY326+lesOnsZLg9sBRNMwq5NPRgFV8cL0m9/eoWkQvSOraqWC
         9T+kF4IdQo8piQ5xG8RV2E/Nm4Jo71tRnu6BGj0HGbXeiUEp+c+m/xX6w1nhIGIoOHPL
         uHdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798489921; x=1799094721;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=p8e1lZ2FA3l+2QoPVV14F26OqLTpNfoAZrSZ+7AFkDQ=;
        b=p3CjCI66m07nRV/+ypRa9snUiKwcoArpXyr8fh3NRFl2YuWa6YPQYAmjAPjc555+nI
         gt2Cm3X/GxqgQymcsPXt/q9vJ4v6o5UYisAgZCWkCigvDNqMiNWJWDHqal3iwOHTRwqD
         /DfZ5nmtaK6065DL53b3IXAan0XaYBbobVBg1Im98L97b48ND9IkCXm1IP0ZqKpjLsF+
         dOS9EBRnSEHGXfRWjYY9CvQG8CEjfJx8zMcscYnDGE4sv8PQLbYM5+Q5izAylw2mQU1Z
         LKoVt+KcSxSUonmGkcdwW0ButA/0n55XDdqFsOPOgjsxJz0nv2aWRQgEh9DZwts3mBtF
         /UdQ==
X-Forwarded-Encrypted: i=1; AL+hErEOqaRYXrlQgxTB55LPUpn6DhAT3rBqyxPIgV00S454z11an6TPLuEy9irxsO4wlQpkOOuObizDHWLAIylb@vger.kernel.org
X-Gm-Message-State: AB4q+uEmNw3VI+cdUbVheBsASWe57Hihr7rbEQuqZt881M82zaNJbdZR
	9FAaFYi/BnufHnXKyeubTnSdSb52tY6sKur6IqwGeR69LfZBEjRKS9MJUXm22EMquqsgzgaQnlB
	tU7+PTagb16VUfSmhOqvBdEJ9M1UG3iLc1hY6Gjrf6pXbg+qxQyYGXhXAoKpG31CKaGmo
X-Gm-Gg: AZFdTZdNh+9xgGlInDcHn+BpaqA0NW6Uwv2cLN+jJBdkukgMl29skv/mFHR05XkjcUK
	pjrylVLDGAe+qyDainPFD1fkJdJWJTFPKDfStklZEddNS3Et00HrFhTZlX6Mu2NXZ4j006h/eIc
	kfe8CPr0g/EOc/KChhyn8LLNdpP/yLdLXPCK9DZn9mmHxnLCh3BhkBTU8eJQPCQ48znijjTN3Bt
	OdVvXXEbaaBSbl6Zm/hH/6cb6xFGHch1Y3JvnN/M/vnUhfxrvPZcvcp90W9qamLPdsTEyG8trna
	lDvrUTsGMjNSR7Ysvd9XkGsZ/HAHn2dDbxwAly8azmLrFHuTH6XIj/QGx/RMWYiDydxHVMGJXLX
	DHNhItZmuJcHNw9VNO52Pck7keHYnR0Lypef5IAfQzd7AuwXVIOE0ulY67h/o53Alc2wLlIp/25
	q0JnAPGY5cJddXROo631WWABWANa76PC8UWveu1CFrX/c2fWkOBb00KxdEDk/vBdAyyvJ+CviG8
	H27zGA=
X-Received: by 2002:a05:620a:7114:b0:957:249d:5ea7 with SMTP id af79cd13be357-957249d5fefmr3472652185a.42.1798489920794;
        Mon, 28 Dec 2026 12:32:00 -0800 (PST)
X-Received: by 2002:a05:620a:7114:b0:957:249d:5ea7 with SMTP id af79cd13be357-957249d5fefmr3472647185a.42.1798489920246;
        Mon, 28 Dec 2026 12:32:00 -0800 (PST)
Received: from tern (2a01cb0807de0d00b3e43f06996e032e.ipv6.abo.wanadoo.fr. [2a01:cb08:7de:d00:b3e4:3f06:996e:32e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d53sm64748637f8f.56.2026.12.28.12.31.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 12:31:59 -0800 (PST)
Date: Mon, 28 Dec 2026 21:31:57 +0100
From: =?utf-8?B?TG/Dr2M=?= Minier <loic.minier@oss.qualcomm.com>
To: Wei Deng <wei.deng@oss.qualcomm.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Manivannan Sadhasivam <mani@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-pci@vger.kernel.org, linux-pm@vger.kernel.org,
        quic_chezhou@quicinc.com, cheng.jiang@oss.qualcomm.com,
        shuai.zhang@oss.qualcomm.com, jinwang.li@oss.qualcomm.com,
        xiuzhuo.shang@oss.qualcomm.com, mengshi.wu@oss.qualcomm.com,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Rahul Samana <rahul.samana@oss.qualcomm.com>,
        Yepuri Siddu <yepuri.siddu@oss.qualcomm.com>,
        Vivek Sahu <vivek.sahu@oss.qualcomm.com>
Subject: Re: [PATCH v2 2/3] power: sequencing: pcie-m2: Add QCC2072 BT PCI
 device ID
Message-ID: <azLHPUTReJ4E0tVj@tern>
References: <20261223-b4-qcc2072-aux-v2-0-477c63dbf9fc@oss.qualcomm.com>
 <20261223-b4-qcc2072-aux-v2-2-477c63dbf9fc@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261223-b4-qcc2072-aux-v2-2-477c63dbf9fc@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA4MCBTYWx0ZWRfX+QH8OLGFeaVJ
 t92sIuHOs6RG1MelWCHNjIcPOKsbeLLlS1mvSq+OMLnsinKRAZ3lfuuQRtOltJUWlPBKbRaz32Y
 vHA1hf4cBJF83X13m4XCx/hkgSJphRw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA4MCBTYWx0ZWRfX17b/OfB2Qe2C
 Pvq+ADuiJPBK0CJcUfL9N/cWnJoLk34Bf8g6DvioLTbUKvaI2SxPWjzCrjZp/aKbqM72nv5N5Is
 CEZOAZlmi9l4YdGDbw0kVUVc2qkrC46UGzvr7f3Kjb3+Q15yYs4mvxiU31AxfMjgynJxOe+K0eR
 qFPj3z6r3HmvqkzHPgwvYZqn52HOuWG2n/YwLWPtnPCFVSIbeY9NobQHMvTTOSWmRw+FPo3eJWz
 B+1xMYettJgMf+t0F28rxlfJnyHmVJdaHq6uNFbNQQTp8SzSTNqcdg42m2GnjkTjTl+Vl8aIFmx
 HsLvAeofyvRBlYhQ/Py3c1Gmr2unt/2gqbVoyEQVFvO3zOEqkz0VBMwH4S0kavuNCovGoyhv12q
 07ebJE1lkbaVqhjJ1apYGO+JMEdaUDalz5kozi84ezuIiN9Czu3Yr7vPwfSxIRVzUBUY1NhMY8B
 fkZu8vZBwR9V9+3+kyA==
X-Proofpoint-ORIG-GUID: WAcTcd50-cYeyKskJoboK2vtmJRMEXMn
X-Proofpoint-GUID: WAcTcd50-cYeyKskJoboK2vtmJRMEXMn
X-Authority-Analysis: v=2.4 cv=P9yvFSAu c=1 sm=1 tr=0 ts=6b32c741 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=oUbFLKuASIDPmWaIcZQA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 phishscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280080

Hi

On Wed, Dec 23, 2026 at 02:11:57PM +0530, Wei Deng wrote:
> +	{ PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x1112),
> +	  .driver_data = (kernel_ulong_t)"qcc2072-bt" },

Could this match on the subsystem ID, like the other Qualcomm entries?

QCC2072 also exists with Bluetooth over USB (0cf3:ea00 in btusb). With
the bare device ID, such a card in a slot with the UART wired up would
get a serdev and a qcc2072-bt auxiliary device too. That is what
a39ac4651e3b ("power: sequencing: pcie-m2: Match WCN6855 and WCN7851
UART BT variants by subdevice ID") fixed for WCN6855 and WCN7851.
Sashiko raised the same point on this patch.

One ID I can confirm as UART is Foxconn 105b:e14f, from an ASUS Zenbook
A14 (UX3407NA):

        { PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x1112, PCI_VENDOR_ID_FOXCONN, 0xe14f),
          .driver_data = (kernel_ulong_t)"qcc2072-bt" },

Bluetooth setup over UART completes there with the earlier serdev-based
patches. I have not tested this series yet, and I don't have a USB card
to test the other case.

Which subsystem ID does your lemans-evk card have? And do you know which
other QCC2072 subsystem IDs are UART variants? The ASUS Ascent QN10 also
describes a UART on its M.2 Key E slot, but I don't know which card it
ships with.

Best
- Loïc
