Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847462;
	b=XHaYJucfhJL+CIvfr/bJAKSCQRO0IRhaSCVvgHRWY5u3oQMSrB6fFAiN0UnWPzGYiViL
	 +4630tn0+96e4LxYmBGcFVsCumrnMmOH55fk7LlaokHfolMBAVicXnfdTfqIYB4FVi3n9
	 hDUSy5rRl1qtk6+ByT3xWMKPr+z8Lv7gbGYl2JiAP3DZrCwV7jc2B/yK9IfdL6wV6AQnB
	 I/zvo3tffJ96FyGimHzrVyEMVDmhThcIsrXMY+wDQvyk2OHG1uZiqbBoIBSTh8oPNSdb3
	 ++f3p1oPKpqfWtc0dFnhBme+L6F4QobC0v3pYvFfQpBxEQuQZlDbwwrSZaM1v4tRXsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847462;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5jygXCESTgUKJaHmlEbkYcXn39N4ihf7eqN3z9BQ+YY=;
	b=VxkNrGrXRzrENpieEYQbfvOoOKX+GWVmu5NidEYyGWQAlntCmD5EniATbs0pE8Bo2KrB
	 2+3ybujpf1lg3x+APTyKUboe5lt6pPuqPqMiRmFyGNXMdA1yEOmPqbIdMeuwA5P+wMQo8
	 cq7bhNhl7YePM6kHKsnx10RqVwaYNhFmfipo3/qTQ4twc31mtqNeERA5x1oxxpJRLmV0E
	 6L2wrA0dUFvFPNFlO1TOniZSu0BhB61RAnJbuQ+14N20I2KgfWQgKDXp1dmFVN0pA+ANy
	 cCW5ewTjOkMxPoaUT7WwHSB3hNdoLBCTgRZivk7hLzyTHgY9BE2r3V4/MQAexJPpCDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZojWQfmK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NCTqw0fA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D33D7606A332
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 10:04:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D33D7606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZojWQfmK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NCTqw0fA
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL9nhhn1058964
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 10:04:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5jygXCESTgUKJaHmlEbkYcXn39N4ihf7eqN3z9BQ+YY=; b=ZojWQfmKQ1A4X4jf
	cbztiwJyy5j+b3IIvc07f8gdKvb4GN9DhUfi7StJirh+VcIR+8DWXMTTm5XvkK44
	gWqMQ5a+wGfv45SR1K4UuPhrsTUw2+60ePeSbx39fFQQ1H6zbrIQjIsTSCYYRvEE
	Z8JQewPxxZgvcsSmSI6rp4gy0jpc5ar8ukllO0dtIoW7L6iy46PDMYj7RM3pznhi
	jfQQt0s3jXe611EhJjKInPhZidR8MEJsZUxcSuMkzpUc+O3s4JS/JsrObRgqdGkl
	KPpVuT5QOlAvngimjFLgTj9097J26LrOGwx7Y1SGr1HfLVRZLsKtmg7EWm+pUueo
	NcDn6w==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq0vx89ja-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 10:04:05 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cc4ac5feaa4so2796330a12.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 02:04:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797847445; x=1798452245; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5jygXCESTgUKJaHmlEbkYcXn39N4ihf7eqN3z9BQ+YY=;
        b=NCTqw0fAfX5RHIzbJnWBITha8RF0vCvpVEZD8iPieiw4+HdsIDQHwalQARh6QFJWiK
         /OgzrJO0fnA1j6LghCEwFgej07XXESz9/bobOte9JInQvjbUT2zpF3Kxmb+y8VphWa1M
         wKdaLJNwTkwSbbj8XZL9ia72lxD5wlYgRl9+RRmi93MrocSCjKyGK0QwZhcbIO0NNtya
         JTZzMD6iYdmmy18gsXaARQiC1GnCNBX9W0kAIKgbPYthBvqEvOrslADCcniPCH0qIGcL
         L0RHnH4puP4P/rkUSYA1zMpcx3tupWdC2HrNvCcZqyxxiG/GqG9Wfe7+E3YnIwNQ+xE7
         3IdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797847445; x=1798452245;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5jygXCESTgUKJaHmlEbkYcXn39N4ihf7eqN3z9BQ+YY=;
        b=s/pQqPkM14xCLdj3YdcIsZ7JDMua0fWWNo1W/W0mhOxHo0RVBGm93wszZ+ADO8aPwn
         d4pBK/YtGDTiLauic7MPPrxlgPRhCt7hfBYatnEhvWAmgbKPLrPg2EyBprEfPMAEaIIU
         3Fn6dZdIobcwXGVkRmUr8tJbl6oQqUDuz2pb0rughzPAxQlDtZpHUidJ6KEO95Rkd5Md
         DFxz8ju5dIT9OPkkPYgUUZpUQ5kAGTIsL3AqHHBOVmvxhxKwnrgy3jRjn8pdkPnfNTew
         cHhp+DHuSl8ap09BgqQW2mmCUoLkVwGvba9mrz1pFHovLQ6IGa1C+YXwTOLGAodck/QV
         a/3g==
X-Forwarded-Encrypted: i=1; AL+hErEHzUHkU1RFEd/kr0D4jQiGOC++phZWIAVVEmWsGK9sRMliKkfsVmszbz2LSJwBwUfbX3b11vXPj1Z/YzUV@vger.kernel.org
X-Gm-Message-State: AB4q+uFrfHzXjj2NqIYc7+AE7FPuxHKnXj/J6ZAtvWdZ1Diada/Zk7gS
	H1uSrF+cEaIciujr+YeMPpaAFcl1VDQLtNvG19BxyandSV2ZupAcZHWYUjW4YDBrn60NYRbxCU6
	hghZSJS1Dh9kjMy8/KlOzTVafsspAsYHh2uAab+tEXTXgOxK+xKHQQQTyZ41DIGQJqDDh
X-Gm-Gg: AZFdTZe0d0KNkwRvvwHiuh7DDQnZQBl1FwcxYDO0DddfFawMgWtmn0PoWXHbTaNT3QV
	yaNeKMmKGQBD7z9KH8WaTDP9MmmubNhsCDPcxbCbn/GmF1T2+l8SNACjn9tkBG9jaF4MzyGAgbk
	nAvfbQOTJWQU2cbwUbM/WNL8tWZ5JhU9eqA2bMhKP6PfmS0SI+K2EtNgh0+1hYuDOn08x5JxelD
	lGulEE1/DTbjpKqxp/uM9MRLcZyAr1En15z7WiiIj9JXa2deUVx4WvekiDeTniYJqg9ygClqL3W
	CwoI+8Xjf4PS0Dj8adgr2j0YKSTBLk+iB1HzM2UC5TlCK6KWejbmZA61mX94DFlj2GDH6nb3urr
	j5BVt5bA3Zw0mgrPzt9eVZdRo+Q+lZqUrE8cqNouaWNlIVmx4Ak7NYuBCg6igDIDT50bG91SoO3
	wVLfpzEO35l70/lhY=
X-Received: by 2002:a05:6a20:258a:b0:42b:ed72:4302 with SMTP id adf61e73a8af0-42cb678a50bmr6298102637.30.1797847444988;
        Mon, 21 Dec 2026 02:04:04 -0800 (PST)
X-Received: by 2002:a05:6a20:258a:b0:42b:ed72:4302 with SMTP id adf61e73a8af0-42cb678a50bmr6298071637.30.1797847444493;
        Mon, 21 Dec 2026 02:04:04 -0800 (PST)
Received: from [10.218.42.123] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d129e96sm5472445a12.6.2026.12.21.02.04.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 02:04:04 -0800 (PST)
Message-ID: <bceb70fe-5ac8-4838-b493-5ac74e50b60e@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 15:33:59 +0530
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
Subject: Re: [PATCH v5 2/3] tpm: Introduce Qualcomm TPM driver
To: Sumit Garg <sumit.garg@kernel.org>
Cc: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
        Jens Wiklander <jenswi@kernel.org>, Peter Huewe <peterhuewe@gmx.de>,
        Jarkko Sakkinen <jarkko@kernel.org>, Jason Gunthorpe <jgg@ziepe.ca>,
        linux-arm-msm@vger.kernel.org, op-tee@lists.trustedfirmware.org,
        linux-kernel@vger.kernel.org, linux-integrity@vger.kernel.org
References: <20261120-tpm_qcom_driver-v5-0-3d9321ace107@oss.qualcomm.com>
 <20261120-tpm_qcom_driver-v5-2-3d9321ace107@oss.qualcomm.com>
 <179757825319.126338.2950667791858631824.b4-review@b4>
Content-Language: en-US
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
In-Reply-To: <179757825319.126338.2950667791858631824.b4-review@b4>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfXz48CZHMp7G4E
 5LhHAxQhr/ajFj8lQqpX7GXWWi90bZaPy3KM8njBnsffM8SraU9+FbVDy/irspfSr+l7R+Psh5J
 uHCQU1AjUYXqeJ4PgZlJP7L42MzT0w0=
X-Authority-Analysis: v=2.4 cv=a6qlZkSF c=1 sm=1 tr=0 ts=6b28f995 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=siBYS7QW6h_FrHcN3m8A:9 a=QEXdDO2ut3YA:10 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-GUID: _fC_terKgOOeAziJtXCraqK8SYpMkuN_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX83EKztx27HSp
 MnEvIOlZuB8iUu1bfPXCjeurKDebFFAe17eKOG5uq7k8CZexpHOriIAZuDeReFY/koJJiPSu9Lt
 A/z2RJI/4675gYwHbW/85+GXcQKeYr5ggLgduSH1L0i1JioaueU3DVUYocT3HN/nT5qpXrQ+0sy
 nxLeQ6qbAL24HgBP5oX2RxCnvbzhLHcNBsriE46J5hEdXplW3RQfnUJoThfwCB7FUXSCFq6pqX2
 vD3g+oKrw70mC+9blQIELuVSVhD6nMaT08HnYeoErNsAUc2ABZ0LTOpPEXxOK3NigSsnwaDunxS
 UG9Yla/T+pIsB1IB1Zuv5uECP3uuyuCpomDIfM78h2ymuVD5e+iiDKXUfG//A/cpCHc9oMI8FW7
 FT3DqkL+Zd/+2hbNgKIY6RalmgJwSGmXPw1x7cOFJlaPzXiIzBaImP5QwjPjTWqEMEeEMXL/m/b
 56aPKOpggI/QCRLJTnA==
X-Proofpoint-ORIG-GUID: _fC_terKgOOeAziJtXCraqK8SYpMkuN_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210026

>> +static int tpm_qcom_cmd_ready(struct tpm_chip *chip)
>> +{
>> +	struct tpm_qcom_private *pvt_data = dev_get_drvdata(chip->dev.parent);
>> +
>> +	if (!pvt_data->is_dtpm)
>> +		return 0;
>> +
>> +	return tpm_qcom_transfer(pvt_data, QCOMTEE_TPM_TRANSFER_START);
> 
> As per your reply to Amir on v2, TRANSFER_START is only an optimization hint
> for the dTPM SPI transfer. Do we really want to fail every TPM command if
> it fails? tpm_try_transmit() aborts the command on a cmd_ready() error,
> while the go_idle() return value is ignored anyway.

Yes, it's an optimization command and I wanted to understand why the
optimization fails so kept return value in recent revision.
To make overall feature work without optimzation, will drop return val.
For go_idle, even after returning value still TPM layer won't honor so
it's no-op.

>> +}
>> +
>> +static int tpm_qcom_go_idle(struct tpm_chip *chip)
>> +{
>> +	struct tpm_qcom_private *pvt_data = dev_get_drvdata(chip->dev.parent);
>> +
>> +	if (!pvt_data->is_dtpm)
>> +		return 0;
>> +
>> +	return tpm_qcom_transfer(pvt_data, QCOMTEE_TPM_TRANSFER_END);
>> +}
>> +
>> +/*
>> + * The raw TPM2 command in @buf is sent directly as send_command's UBUF-in
>> + * param and the raw TPM2 response is read back from its UBUF-out param.
>> + */
>> +static int tpm_qcom_send(struct tpm_chip *chip, u8 *buf, size_t bufsiz,
>> +			 size_t cmd_len)
>> +{
>> +	struct tpm_qcom_private *pvt_data = dev_get_drvdata(chip->dev.parent);
>> +	struct tpm_header *header = (struct tpm_header *)buf;
>> +	size_t resp_len = min_t(size_t, bufsiz, TPM_QCOM_REQ_RSP_SIZE);
>> +	int ret;
>> +
>> +	if (cmd_len > TPM_QCOM_REQ_RSP_SIZE)
>> +		return -EIO;
>> +
>> +	u8 *response __free(kfree) = kzalloc(resp_len, GFP_KERNEL);
> 
> This bounce buffer isn't needed. qcomtee copies the input UBUF into its message
> before the invocation and copies the output UBUF back only after it
> completes, so you can rather pass @buf directly for both:
> 
> 	ret = tpm_qcom_send_command(pvt_data, buf, cmd_len, buf, &resp_len);
> 
> and drop the kzalloc() and memcpy() below.
Sure.

-- 
Regards
Kuldeep

