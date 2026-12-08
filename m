Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720216;
	b=EmyZagMrHX+sSSwPyaN9f8q8yUtvUyr7xWaEy9SqwfnWifeE0QJ3DR6ITXl4i89xWFLC
	 jj7XQ6hnTosU6HI0s4HwQwTIhOkMBSfi81LIySUUX5+zGSvICI9xPtCRZ89OEkBWxW/I5
	 1PTcHND6KQdhMG5BBUSry2iDSuJF+oQ6KHuWGIJcJs6df8p/clOqnpns0q2csKpVwsWZy
	 QE070yWbtIc9t5pD1+fVAo7AcfaFXHI0WU5irgKXm3AMNfPalo0fi8LscMAzQ76qfpsdu
	 ZPQllPgVj8sdbumi67UmrsWflC5hH1rpJvTmCzgg4iU81AbXqtrbIEKH+XeevweDjGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720216;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MpnWMAv92PHQTVxwvDiyb2SMy3Oaa6dQy+pVEe7KIBU=;
	b=zCSNfXqxF634D/mVBrPpZhzcb0YYq6DIyD7d6BlNKiZLSU9w4Q8tvFN8aW+23H5AmWRC
	 62YAQgt9XEJ2j7NMPNG0o3iXdNn/DwASfchzErUdgPciJp2HCojNO55knEedkK2B/s51F
	 5QZOI/HjIhra+8osjVXVhTsHWc0k2YtJFc2AJpsCHqpLV9tg58FMAycDcjsJqp7z45qOq
	 L4nYtfd7Pd1caGCGlcAmUz8pyedyzUy8ueh4jvHwWv9OM+soRj/80KfNea5IIUXYwy7GZ
	 Zs243J7qsQzeZq7L9q7en0mLfmQkPLrUgG31hxrgGzZz73u227XgOU+t3P4AyGdJDfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WJ9KhHGf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I8SyGVJK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 418CA606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 08:56:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 418CA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WJ9KhHGf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I8SyGVJK
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B854qvY1189735
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 08:56:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MpnWMAv92PHQTVxwvDiyb2SMy3Oaa6dQy+pVEe7KIBU=; b=WJ9KhHGff2EGeLcl
	Pl11qQr3sqLnC6cXqLLZXRFu5uq5X4SgFyw3haIUQcwVtaMTws1C/H4+t1HyOJyo
	NSg9LrbaKaDg9cEJmKqP7zSTyVjxlDqgMTRCBgjjGJ8uf/L1IgV7M5XfqECu7Sqr
	bCtlYf1TRyiWI7kiMZPtjmOlsDhdIgW4Q3hVtley+FMjX6LLmlL6JkcjQIoLICcc
	wlzUq9w1/oWpvNhDErX8srM2uia72ekIJI94jJFYhhPzuHjb2DknNeFIfZlpJstl
	HOnVzEz7aMUYQAxmpppOek0sFOB5unoU4iYu5rI/pi4M91MqWxB9ZmgXttg2EkSu
	2K92mA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jebea8ufd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 08:56:54 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0e3ffabe0so56090965ad.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 00:56:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796720214; x=1797325014; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MpnWMAv92PHQTVxwvDiyb2SMy3Oaa6dQy+pVEe7KIBU=;
        b=I8SyGVJK1NqFM1b141V2i9+P0nf7MmHxmdEsNJyd6A3v1lIh6n+mNSPTXDLT0TTGQ2
         10TUJEz7IRN1aDgQloSGvri/wRNFlkHksgetKgs7JnmsPhDz/ReMetz9cTjLgHS1P3o7
         o4I4Q7RUZNnUC6GTj1wwjhjRfdO3cWoRUpIst6gwr0Nu6sTsKqoahdsePFu7UcOx0r6y
         OCdpkUZ5ZukCyqRUYUcjiJKmWILSrHd/lJ4XQSm+Z3qnJxFcj8J52cG0eN+2xQ92C9hC
         szvUNpxU9IRB0QmZcbWEZMesFDPvcn99l4gpG2wduR2HnMKwOVHQc3CNXz0/qzYofsWJ
         oHJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720214; x=1797325014;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MpnWMAv92PHQTVxwvDiyb2SMy3Oaa6dQy+pVEe7KIBU=;
        b=pO8U8+9YszH8xz6PcSXR9dMM2+5AiwK4S7mmBG30G9KGst6z0No5qwZpFN47PXzqbD
         knV6EPJL70xy5SWKJ8ToT5g6ziOPDNR0qD4K45zORA/RtmJqEqjgHX6L3FccZIhFrQtp
         /W/CZBeVRxS8HNW9Gxwq2mdGZobH66xo4x7qjnmo2i6cU1+yFgJVYFMmyEJQSe9vhjpP
         7YLEaUa7VCCNuKhvOGz9s9DnRxMbqBL2SyOpeWMrhRlhU0Cx5A38lqVPRK6FzPf+R+vU
         u+9OqfpHav6qozIeBbQX66jYdW/ocJgHjLVSXIpvaW4qD+6zTK+E/F08zyWcWdb7Ctsy
         RYaQ==
X-Forwarded-Encrypted: i=1; AL+hErGtY4+5OQ8FsgYnBZE+G+MRa+zoZXD+YbOnG+ykDuNpffZ1tYr97gSAh9I24EJHFNgZ/vddFAmYePXtz9jk@vger.kernel.org
X-Gm-Message-State: AB4q+uG/2/eN8V73bqStvPrzQa/zw2pno3vYGHEXe2fz9xrhaWsA18eG
	E/esupTYfU8pdBs2bOfKU+A111XnILVZ8R/v2MfuXySE2lZ1uNSX0GYIsilXebyevTgH+mPnj7K
	3E2+T4yfFOGRl51Z68+m4nHBUKUsdjHO32L23wCxxidwMXCqLJm/uT7R34FPmmvtShspT
X-Gm-Gg: AZFdTZeH+ri35LEriDYB4Up40LCPMdXkyXQtbUgkcFZDodzhoknUzMkObY+TD07vU7Q
	14HKG6FPLzfGfILMEGNL0eSyPiT2oGJjiWWbajUfwctSQ2+MwZ8WwbL+WMOuhdrkUUIg6cEXLP2
	nfnvC5I9QxjPskd0O/D139la2Y/i/qZJiJpDombI7hZ+VpA/ZvVNKJdszsNKWgiYNE7uFefIXdy
	qhmmn/a/yM/nghpVoSuH+JtXtWYguIxYS1ML4Lk3qMAomZxVWQJtdhC9nIQCsu2L79ADXkyOzrB
	rgAgQ22ciKmmvuQs26cjDB/7oHBgYbbVhdYhwTenPEZ2Q9WGMMAEmvr6+P2e0P1SftDOfSFbuW4
	ge6LMCKSmRankDSwCFTZAtqdyixNlOwS7Zedjc4Xyd985pWaqnqCPt8eB111SG8nvdVTWmNZF8c
	Hq
X-Received: by 2002:a17:902:fd8b:b0:2f1:906c:23af with SMTP id d9443c01a7336-2f1ba1a8805mr117674655ad.43.1796720213739;
        Tue, 08 Dec 2026 00:56:53 -0800 (PST)
X-Received: by 2002:a17:902:fd8b:b0:2f1:906c:23af with SMTP id d9443c01a7336-2f1ba1a8805mr117674435ad.43.1796720213276;
        Tue, 08 Dec 2026 00:56:53 -0800 (PST)
Received: from [10.218.7.34] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791c609sm64007695ad.34.2026.12.08.00.56.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 00:56:52 -0800 (PST)
Message-ID: <246415da-3c83-40c5-ab7d-90f74c1bb47c@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 14:26:48 +0530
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
Subject: Re: [PATCH v3 1/3] iio: adc: qcom-spmi-adc5-gen3: Free TM auxiliary
 device wrapper in release callback
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
        Andy Shevchenko <andriy.shevchenko@intel.com>,
        David Lechner <dlechner@baylibre.com>,
        Jonathan Cameron <jic23@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-iio@vger.kernel.org
References: <cover.1796242847.git.lee@kernel.org>
 <f3d2f3071221d2f6f2c36019b8bf5a516af1b2a2.1796242847.git.lee@kernel.org>
Content-Language: en-US
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
In-Reply-To: <f3d2f3071221d2f6f2c36019b8bf5a516af1b2a2.1796242847.git.lee@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX0U1euu98Cy2/
 LzhlbR98tAvngzXgT/p3JDoMnOR+uQZpRQJoaUHqoGyb85HyrHvdPhim2eAfcQbMQI+5pL9AmZH
 vC6Z1quApFl0kEg2/y6LyZ5H2pwWq22nqwjLQgdhvmEcd4lcV5I2QN6vfbUmT98omp9ud1YyQfY
 PTZCWtQfo2tcC8bBo67Vw4FsE5lnmZ2XqQI7mfAVv1IuxrP48VxG2UUyzFu56uxigU8yi+Cb8j3
 Gj/qIZdtSi6E6S/PeEAorjOdXtnDzF9Waa5Rv4QXedJxXxzwqUiA0BwTdKQHJe5mXgue7Sz5iRT
 /zIMJRfVffnT5Lbx3xW0XMUM4bRQlTSEf35n1OrXGwJYGwz8537i63rP565ILQB7Sbf8a96vrab
 0yJKxJX/vZJcPBsBnESVu0ZgyVuKCXUUGM9j+FSNoyes2lb9CEtTPDIo/AXraB7P2u3z4ZoIIWS
 QHPHVtmRJeOZx8scR3A==
X-Authority-Analysis: v=2.4 cv=UePE26SN c=1 sm=1 tr=0 ts=6b17c656 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=jDxGEC37IVxvce6SKtsA:9
 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX3+t51f8cPz0/
 tgeCmmZH/l6zdAdJ4OFeBkoh73KoTP2W9EdzsWYlKrH3O8ksLJbsVzh+TE+2izgar1VZa9mWgHR
 QqLcJbJADa1HqYceCVtHSIrX9CjWMik=
X-Proofpoint-ORIG-GUID: hIGOFhH9sdJZW22PLsNSNkbyrJ2Qi5P0
X-Proofpoint-GUID: hIGOFhH9sdJZW22PLsNSNkbyrJ2Qi5P0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 spamscore=0 malwarescore=0
 priorityscore=1501 phishscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080030

On 12/3/2026 1:51 AM, Lee Jones wrote:
> struct tm5_aux_dev_wrapper embeds a reference-counted struct
> auxiliary_device, whose memory must be released from its dev.release
> callback once the final device reference is dropped.
> 
> Allocating the wrapper and its tm_props array with parent-managed
> devm_*() helpers and providing an empty adc5_gen3_aux_device_release()
> causes parent devres teardown to free both allocations immediately when
> the parent unbinds, even if external references to the embedded struct
> device are still held.  It also leaks the OF node reference taken by
> device_set_of_node_from_dev().
> 
> Allocate the wrapper and tm_props array without devm, release them
> together with the OF node reference in adc5_gen3_aux_device_release(),
> and register auxiliary_device_destroy() via devm_add_action_or_reset()
> once the auxiliary device has been added.
> 


Thanks, the change looks good to me.

Reviewed-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>

> Fixes: baff45179e90 ("iio: adc: Add support for QCOM PMIC5 Gen3 ADC")
> Closes: https://sashiko.dev/#/bug/linux-b738d116-f32b-4edf-aa73-77827b79a407
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
> 
> v2 => v3:
>  - Rebase onto fixes-togreg (resolving devm_kzalloc_obj() conversion)
> 
> v1 => v2:
>  - Include linux/container_of.h (Andy)
>  - Move auxiliary_device_init() earlier and drop devm_release_action()
>    unwinding in favour of a single auxiliary_device_destroy() devm
>    action (Jonathan, Andy)
>  - Move tm_props allocation out of devm and free it alongside the
