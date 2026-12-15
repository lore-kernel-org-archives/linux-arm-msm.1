Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328212;
	b=Ud0HrJJ9vUR1bBTHYxU2hJXwOBIdk5QzG8SFo0W7f0V+xsXj8qJDQwmKk+RHpk+PjGBI
	 ibjpIxHBAnaWDIa/qS0+bTfDRvIZ8ayaoP/+33iJ4USrr51A6/ioktUxWaazCu062UJBt
	 5PpKTbfgO5kwMeGOsGmdI5OPf1VJpeTQKjaJvAaoLTPtt/93a2GeNhIsKMuwhczU26LgP
	 9RCid3snS0oUbST5EZzpbqx6oCPcf+bexmmz0xJNWOJhsBECqI24rSeGY2IVEZ5rUCTBm
	 eSAzgy4sfn+caO+Ocl9YdkcaUSYUIkZq1KtK0CFSpMat/ZNua9QNymc5ZP6NBw1ZnZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328212;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=beWQ6UqAl7w3RTGq66PgMDiuh9uY28dkSZtK0zZQwXQ=;
	b=JTe88+GMkWqx1D5yjmM+bPxBK/YbqE/ZGtfChsJYXeMfJZuYwduKSnIxH7hb3ZUR/hu2
	 HyOjqFbfQHyXpdsTtUG2jEBYsXNkIC0CWUjXUHctU0DQBY8y8RVv/5zOgZuJNYCTNtQqE
	 jYhasbm5IJWhamym68W+jWdInHuaa7dTZm0fau7qvPDv0aeMKVVxFIg2oaBAoe1Jp6MwB
	 2KnD44toaK2b1LN85mrsa2icYTlxKdD58WsQMcysHulTpQE1O01C2BphzrCu5ADUK+vUQ
	 quOAfPX2mDmhlodEOLF82hgB/c+BQMiZtltqfWj8sfT99Z2TDDXx8Sw0cwIuAZYjjyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="i/B+q50T";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EOto+Xcz;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78245606A6A2
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:50:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78245606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i/B+q50T;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EOto+Xcz
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9KfIH2763084
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:50:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	beWQ6UqAl7w3RTGq66PgMDiuh9uY28dkSZtK0zZQwXQ=; b=i/B+q50TTXjl33dH
	AEnx/7BkWe5pDSeHm4pDbbgP6SYSrIVUmMseMM2kmwaUZWHpLKeffeFTNtywD3Dt
	0RMAQh9/Hl+LS/UwVDTJInAv2P86Euio3R/lk5LK8IlrjyeKfE+7T/A7mpqbr7HE
	8451zF/vcrinfTlAZpNSuA9fElUnepLwkY5632IfRaocBAMZO8YddEZWhwYHVmqv
	Lq8KqoOoMvTnqKlAm/vAg4SAtLt9MHzRFHY02Erl/FrGx7vUdTGveZ3OoXOYoe+T
	iukdPMkcuQsx/3kN1ldNIcS7RN6GpZovhwt9Qae52lXE9FEeOnrTE39Zo1p/NvCT
	KkuGQQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5samcg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:50:10 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55eafd730b4so721201cf.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 01:50:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797328210; x=1797933010; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=beWQ6UqAl7w3RTGq66PgMDiuh9uY28dkSZtK0zZQwXQ=;
        b=EOto+XczoBa6rF5GU8IM5OeR4CvNxl9/zWSIpZPB7nBR3j8ecWSWMdPm26M6K2pSk8
         maMLlx5AqcDafQ1eUqimviWeZ0I2Txlxe69etND/YHtqu9RlNb9KqLroyTc0tzTMK5Ih
         6eBgnHIvR0OGRgo4xSKp+/HLx8i9ljzEBE/Nral+rvBCSepcQeb6GKyZ0UThwNi2i65R
         JLkY8EvMfOrgQ3FlVeLS/Wt56YJLimdVQXQTv1nC0Ralv8aFVq0pI08D08Ix+w+RmsL0
         xxeduN9ga+iGixtVzIKKRVKCEFAiHaSsJ3Rbp2ecdNguxE/ryWQab8t1AzxLDV/OirAD
         qxWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797328210; x=1797933010;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=beWQ6UqAl7w3RTGq66PgMDiuh9uY28dkSZtK0zZQwXQ=;
        b=OjW1rp8LjLKIgdTloU521hwb6MNafHPt+eV2oVX1//UGWzTkqzS9NJ2J14l6QsZf3/
         8X99heQwAnxyU/Ze4C4lMubkbPY+DwdHj3G2iqOmD9PDfMBwQS3ffUmnxRH4sfk3KLOw
         X9ZsNWzyRJwi0uXCDyU7Uic5/EkMQ13uHwCo3/HTtEiwLt+aU6sErs5yF6ZONb0KVFWg
         s+2inpBXUTbQWQRkK0/crdB4c9/vlIzLVBryLW0ZekddWGkw2d+fYOKsjRsUlZQiULZp
         9nIfNW7jI1F9vmGopwF9t7fJ7B6CZ1us6iCsx4zHNed+Ue0x7Us64bu79pDdchde53By
         0YYA==
X-Gm-Message-State: APuU4Z8yfCFQ78GJz5HScEUHPmB+eHJB3Ed5SX0gEkN54RKYConARHeV
	jP2tB9sTCB8tYnf0UO+LfVSBvKW/QwkKpjrpMXIbVJX6iy8I8v/zd6Wn9/Y0gReh1VM6XQDsZ1/
	/od8r75YOXdwY8+ZHIwsDcb4E4zz5QCl0FgvT3shlKzFT/negv8sRh3cpn7j1iiCrcYWn
X-Gm-Gg: AZFdTZdoZPl6QxyWNNGmEb8eCJENHh5ULE+fLlS24oi1PM8WbCDCDwPQBN1qPOA23Hs
	sPfmbn7isY1kZedVFseuBrBQJyD6dqzchEaSO0+WJqAMZ3F3Pv8326Kdbz/Qtv7i4i7hsR9WtfY
	62pxDiqDygwPIOteUp7cYlmM/1WpZ4q98y4vgxpnXKsRLeLSuMXoMptUPs5SPvdewwr3fwVRyj7
	VkDX9XFHCWrt/l3LsWYeez1LVxGZX9nyottzXu/RSgKn55U8qqosXiXgy0KQUkas4HRZPhkBvux
	XbNoaHq04luPt4Cq2//YBfkVfVRD/Oz9wSlgdIYAzBSPaFJFPFGCypz/UXR8ZBh8l8fBIDdbYxw
	yASAecsC+J1VY71FhyTKJBt/Xk3YbKac0LM4uTpen/NgeW80Hcgp9sGf14q3hSc4alCjjzFU=
X-Received: by 2002:a05:622b:5a:20b0:55d:36b1:9291 with SMTP id d75a77b69052e-5602ffcfeb8mr29905401cf.0.1797328209653;
        Tue, 15 Dec 2026 01:50:09 -0800 (PST)
X-Received: by 2002:a05:622b:5a:20b0:55d:36b1:9291 with SMTP id d75a77b69052e-5602ffcfeb8mr29905011cf.0.1797328208926;
        Tue, 15 Dec 2026 01:50:08 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783ee14sm37831166b.34.2026.12.15.01.50.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:50:08 -0800 (PST)
Message-ID: <0e3610e3-7070-4ca9-a30d-9b767ccbf682@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:50:06 +0100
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
Subject: Re: [PATCH v2] soundwire: qcom: dispose IRQ mappings on controller
 unbind
To: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>
References: <20261214-b4-sdw-qcom-irqmap-v2-1-e536d60c78db@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-b4-sdw-qcom-irqmap-v2-1-e536d60c78db@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX4uk5YiH6lFe/
 RSmKiblj5loiMTdtWTLq6cvI6bJ6oo73c+dvfp32Ib4Glhx+zW+z0QQYiSvOtcVok4gdWvAK3Ny
 3H18MRHxxdfwTl/lGEq7s3OxqfHaEbc=
X-Proofpoint-GUID: iPxLpi46gKWvI4quNAuNfAfFFx-DV3Vf
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b210d52 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=rLnBtw0eqGdoSu27Of0A:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: iPxLpi46gKWvI4quNAuNfAfFFx-DV3Vf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX9cZxeRv9wcPw
 1lGSrBdq+cynG8OLVttlJoaY5dKGBNQ8v/upNcN6Mi0m3GP31WZ59AsqkTq4ch/jv1dEXsx+uIP
 Y7gLND1EDQUqAU2KmjhDnOlLNhN4LPUCy5CY20/3PkK48vGy7L0C/GKQkTtIc9NHc+iboCAE9jn
 rgS9slUmybrd/JAIvRCUuE3uvRnuo5LbyWNtT7w3RgfD8N2w+7l2GbJy7/F2cMxEISg6QoZFJsb
 dMRrEpv2mJ7g9mAxL8mpKncXiKZ9x5iwc7SLHkAPl5ywoj4m3o316pfL2OiaeIzsjYGbyxP9us0
 0wGRz+I1MR7GDv1SFXWb4dBo+GZnJ4qFWhQlLtls3kPR6VYdTBRuGLmhCsPOCRKX+sFyJUMuhN1
 8ETpKIYAxaKJpUbzXvfZwXe9MyMEwkPyvf0mNZD6dgcLbc7PtS+X9BB7zMymxqSQ+JcpqaQ3LtN
 naEoUwItQmlXqvY/WbA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150038

On 12/14/26 12:27 PM, Ajay Kumar Nandam wrote:
> of_irq_get() creates an irqdomain mapping that persists until it is
> explicitly disposed; devm_request_threaded_irq() only manages the
> interrupt handler, not that mapping.
> 
> During an ADSP restart, repeated controller remove/probe cycles leave
> mappings from earlier controller instances behind, on both the
> primary and wake IRQs.
> 
> Add a devm_add_action_or_reset() disposal action right after each
> successful of_irq_get(), so a later probe failure or a normal
> remove() disposes the mapping exactly once. This mirrors how the
> SoundWire IRQ helper already releases a peripheral's mapping in
> sdw_irq_dispose_mapping().
> 
> Also reject a 0 return from the primary of_irq_get(): of_irq_get()
> returns irq_create_of_mapping(), which yields 0 when no mapping could
> be created, and the code was treating that as a valid IRQ.
> 
> Fixes: 02efb49aa805 ("soundwire: qcom: add support for SoundWire controller")
> Fixes: 04d46a7b3837 ("soundwire: qcom: add in-band wake up interrupt support")
> Co-developed-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
> Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
> Signed-off-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
> ---

Sashiko has concerns

https://sashiko.dev/#/patchset/20261214-b4-sdw-qcom-irqmap-v2-1-e536d60c78db%40oss.qualcomm.com

Konrad
