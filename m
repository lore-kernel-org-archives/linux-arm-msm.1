Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124313;
	b=ztMAzS+PHlzQzOiiGmAEB9GZ5We8n4UM5alTu6lmbyC5lVJpkqyEeeXb5Zmu40gy1Cs7
	 Ns8At+KSWep7HVp/OGuv08+YNLm7/vUPqbK/CGSbYFCb4xvjbgVmFiQiMWmTGTCqRdmI4
	 sMjG95xPWHnBc+ZD5FO48gG2ow3Ow3TloJkl6WaxHUNwWZVrjvYoOIpaHV6LW56Kbb+x/
	 RwV1YvgDL2Dyvv01oD9of8sPEMsJOLbFYb3iySR+RV73fYhZBopk+6cPTk1Dig+mdLHFY
	 Q2iIFCe7EvEOLPX/NwwSbwKXTr3ilCP938MIeY7HOlWSPT5HK6IoBVUp6oSiiVgQu8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124313;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=p5wXt0CeGc0A5KVEWAkUeoK0me5JJICQqG38/NfES5E=;
	b=KVUphPVtbzJddvXRlsoiR+b53/4oy2+cQ3hIBOHRABHfrgZ78C13haXE5d+d8FcWGNbK
	 9UoOKwnbbdrxeRTMoGUhasJaFU2ZHZ9LWKJ+skNvOMjbVxhwojLtlAOVWZqFhf3EF9yn0
	 L/1AHp0rj6bxPwi2CjJFYGYXqcelbd/N2w+SngFHq06j6QqcpIcNbOm4sBRgoYrss2TrN
	 dex3W8nAYXrEO6RQNX3dzn8gwKavhhlTgWGrWtoiCv/YnHL7pj2ZCR0ZCu9x9JcK/PzyX
	 FvJbi/nSBStRr2oHhVnSfU0P3vmrmr5OZpQAYHl3qdxBxQhyZvouEjQpW3aPOIXbnzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D4agmeEK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EFtwIJzZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AB11606A32D
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 11:25:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AB11606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D4agmeEK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EFtwIJzZ
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQb0k1379154
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 11:25:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	p5wXt0CeGc0A5KVEWAkUeoK0me5JJICQqG38/NfES5E=; b=D4agmeEKWq9tcu79
	eAp///+oJjdYouJCC7fvLVYYl8WD8t2nm6MaqeeiOoIPFDJOBLFdCJOir7NIL+Tj
	oTJYB93KpsUve2eyHTtft0/ePIXtVifWMCiwctwBIvp0gM7TrqNJzIJvpJQkFICJ
	3kobyszs6sP1JD2G/5/M0Uce2VX/uY52BBU7gI/PjmSWr+r2TDgAtMSdLF4/Ub1k
	7D5VAQRPVHTEMjACDxmVOjUd6Joq60C9I9Cdjtwsu+xRfGm1mYfJ98khJCOlJzmK
	5miAujAnL3AqfLMiZd+7P6xT/efeDmXTjcjvKks+ySzmty6wNyZTIYJBsy6UMM4H
	X5Iqww==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbk1ap-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 11:25:11 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9496ff065bcso237785985a.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 03:25:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796124311; x=1796729111; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p5wXt0CeGc0A5KVEWAkUeoK0me5JJICQqG38/NfES5E=;
        b=EFtwIJzZJ7TiUAxYGaNBXrx4u5GreiPu2fFyHvyV93L0olub9EtRxcU4XJCoozVdhd
         4ZgIxz6eWZxt9uUED4TwU7LcM5FPQQhziOWsfFcgZYxf+LY7gDQvdbpKF+U0Uvi2VeFI
         SefsWytU4vDeLKFOX1tZR4WxIkxADl7Epzn+EbfTMk4lz9QLYV7x5Jr6CdBPmb3Cghjr
         eV2hsp9YysA337AXyJIJD4lATZSEnfwhVTRp1KixGYEZACfeRUydKo1Q6o/lYCalPZ+W
         1WyJuN3kVKWy7gYhU9pA5dz/dbik04WA8NrYEGLve36Qro1lyS7keNGTymn24RAJNCYV
         4TGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124311; x=1796729111;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p5wXt0CeGc0A5KVEWAkUeoK0me5JJICQqG38/NfES5E=;
        b=JZxh1ExhUJMqCsBZ8RPlKGL7acKT5u+aXOk5qVwLK0fLQcGEa1IwsoYhZBaipdhKzl
         0g/H+s+iNkjjqQ+bF73YLTUrbvkWTHI1NVA3ZoeX/PIP/cygbJyU3XUhZcj37WK8yIUO
         Y6BBLsMtyLvcG+ItXKRk5/NOOke1gu1NvvLj0JVj9MAC//ot9x/Zmf99lVyoUTMv/niY
         zS3aWA1S3CbOJri0dctLGTDccVOZRdH0YVNH1/EPax2oJXM5MS7HTde4dmVcQamhxUn0
         nyeHmgQ39rpu7DNjIBUBc2JHT/6fQzVg+PRr/uas5o2muU5kSfYlb6thfhK7LVl+BzpY
         umlQ==
X-Forwarded-Encrypted: i=1; AL+hErFKkJr7QSdRro8Viobc9VT2E574eK5cidCM6rQqPPkMYUesoR67HYxKwiQZmrpv5VNG6g1LtY3jorGkjWqc@vger.kernel.org
X-Gm-Message-State: APuU4Z8W9pvul1nUGpv2a+pEi8qwIspjpxIHh9y7K/v7aVPU31xgDYsa
	Ji+Gc9Ho25Zvc+ZFiQoDotlQC6x3+AptJA8PqgqML5JqG7deIGD6RaZFXqrgrwxiiGimMyDMJ/2
	72gWcxtbKqps78606s/APIbiXSiaskhdkK9yCSWjnDtllxOnp5bE5jLIdfK6kK1e348rK
X-Gm-Gg: AZFdTZe6aK1yKKHSRRR7bvQyiGE/LOauGR2Lqq/c5knHOHP+Anr34z2argi4FK2f/5W
	uca2FnLz806JG1hm8Ofdw9bajWUZYd3HsU6dwxiZjjtEdOk4DbUInyBisR2sDaK2jbGlhUmONwM
	xV/k9B/mcIzT6QxYi6ePuawe1tjxGnrVBmxh1UUaB5oFJ0bGUCoXSSEDsNqGOwvuQnPNkPEXQCV
	4ZeZWUYdigSUUvZoGpTxzjKyb4UPyqMqaZyOBTBe2WpBp6FukExhWNRQoO/FW9U6xrWDwn3u9ww
	SiF8e3nbWXgCdvF+mUV97iY78oOsMasLx1HF1aX0N4h8ZY3no7VWz8NnKRqAL+wuWktSlLYj5HK
	SaO4I5LGNq+y+IJf1uSvelfqtZBoyw11sZJgBhkT0XJT47FLCbULxeHa8U2k05mfttXS7bUBuST
	t5EPU584rGMZHZ
X-Received: by 2002:a05:620a:8386:b0:945:d22a:e82 with SMTP id af79cd13be357-949ba96e395mr6875589285a.27.1796124310753;
        Tue, 01 Dec 2026 03:25:10 -0800 (PST)
X-Received: by 2002:a05:620a:8386:b0:945:d22a:e82 with SMTP id af79cd13be357-949ba96e395mr6875584985a.27.1796124310304;
        Tue, 01 Dec 2026 03:25:10 -0800 (PST)
Received: from [192.168.25.64] ([94.155.124.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf62f7sm70135938f8f.13.2026.12.01.03.25.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 03:25:09 -0800 (PST)
Message-ID: <0e160ee3-86ba-4ec0-b296-f7e92031b921@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 13:25:08 +0200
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
Subject: Re: [PATCH v3 3/8] media: camss: Define timestamp registers for
 csid-gen2
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261127-camss-hw-ts-v3-0-e4b6ad98ce9c@oss.qualcomm.com>
 <20261127-camss-hw-ts-v3-3-e4b6ad98ce9c@oss.qualcomm.com>
Content-Language: en-US
From: "Gjorgji Rosikopulos (Consultant)"
 <gjorgji.rosikopulos@oss.qualcomm.com>
In-Reply-To: <20261127-camss-hw-ts-v3-3-e4b6ad98ce9c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0eae97 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=eGCDHFSXubCXFTSSGhjuOA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=g1F079E_eVglbzH-1iIA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0NSBTYWx0ZWRfXybKeoZEv8jh2
 fuEF0mu+RXppKEH3I30rySwlZwFZ0asmUxzdGaZWC2d5cZYgFSe/ag0FChTqVoucK6ollSowbm2
 lQ7F6AwOIMtFdCc4MXOd/nzNhZCkotY=
X-Proofpoint-GUID: 3tFR_R7FJW7vmxMF2gjf36iAqUt1lOsj
X-Proofpoint-ORIG-GUID: 3tFR_R7FJW7vmxMF2gjf36iAqUt1lOsj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0NSBTYWx0ZWRfX8/wBJ4ZzATDU
 4Smr9FivXgaXbXCru29zql95pT0S/sfjdyB5ZA90mIv1PA4w75yzezlfNtPwXMuu1HoFi9fFRzz
 NIlffvvwq691d1RZdEu45kIjYBIc6NIVpTtK/mifTrGfCncJ8NF6RDeF+AoWqdxcGpxEGN7oNyI
 GLNsj/dlfrDQ0Owe0KFG0E7r5caBFkooWDS8PHxSZsn9XdhVnHxtzaOleZJe7vps4fBcrjaZ9QL
 1BrXHFyUnGOy/hTETE7gnvyjixVU7IBbSUeV+TGZbaQ8hPPxe45yUBNkzxvBp87KtKclGO+qRWy
 R7RQ/aRIfjRe4va6zrrr2vtKaPNInYkS5Cqyqo74yq8uwH23twmLvMEdDZ6bYFynBj6BViGY2+h
 X8b011/wjiCyHPFimcNFCsrvnxShCIJoEvGy4jmVmCFNiQ4eqnvW0lWigz1H506jlQenZO/ePiA
 G5HT7Nv7KJZOwLjof7g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010045

Hi Bryan, Loic,

On 11/27/2026 6:11 PM, Loic Poulain wrote:
> From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> 
> Timestamp registers inside of the CSID block are available at different
> offsets from the CSID base depending on whether the CSID is lite or not.
> 
> Signed-off-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/camss/camss-csid-gen2.c | 16 ++++++++++++++++
>  1 file changed, 16 insertions(+)
> 
> diff --git a/drivers/media/platform/qcom/camss/camss-csid-gen2.c b/drivers/media/platform/qcom/camss/camss-csid-gen2.c
> index a351ac4b91728b981fe80e030fcb5ebfdab138b2..85e9eaf78df75f95d5f44f83b45dc7a3633401d0 100644
> --- a/drivers/media/platform/qcom/camss/camss-csid-gen2.c
> +++ b/drivers/media/platform/qcom/camss/camss-csid-gen2.c
> @@ -121,6 +121,22 @@
>  							+ 0x100 * (rdi))
>  #define CSID_RDI_RPP_LINE_DROP_PERIOD(rdi)		((csid_is_lite(csid) ? 0x230 : 0x330)\
>  							+ 0x100 * (rdi))
> +#define CSID_RDI_TIMESTAMP_CURR0_SOF(rdi)		((csid_is_lite(csid) ? 0x290 : 0x390)\
> +							+ 0x100 * (rdi))
> +#define CSID_RDI_TIMESTAMP_CURR1_SOF(rdi)		((csid_is_lite(csid) ? 0x294 : 0x394)\
> +							+ 0x100 * (rdi))
> +#define CSID_RDI_TIMESTAMP_PREV0_SOF(rdi)		((csid_is_lite(csid) ? 0x298 : 0x398)\
> +							+ 0x100 * (rdi))
> +#define CSID_RDI_TIMESTAMP_PREV1_SOF(rdi)		((csid_is_lite(csid) ? 0x29C : 0x39C)\
> +							+ 0x100 * (rdi))
> +#define CSID_RDI_TIMESTAMP_CURR0_EOF(rdi)		((csid_is_lite(csid) ? 0x2A0 : 0x3A0)\
> +							+ 0x100 * (rdi))
> +#define CSID_RDI_TIMESTAMP_CURR1_EOF(rdi)		((csid_is_lite(csid) ? 0x2A4 : 0x3A4)\
> +							+ 0x100 * (rdi))
> +#define CSID_RDI_TIMESTAMP_PREV0_EOF(rdi)		((csid_is_lite(csid) ? 0x2A8 : 0x3A8)\
> +							+ 0x100 * (rdi))
> +#define CSID_RDI_TIMESTAMP_PREV1_EOF(rdi)		((csid_is_lite(csid) ? 0x2AC : 0x3AC)\
> +							+ 0x100 * (rdi))
>  
>  #define CSID_TPG_CTRL		0x600
>  #define		TPG_CTRL_TEST_EN		0
> 

Looks good to me.

Reviewed-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>

~Gjorgji

