Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302878;
	b=yaWNfHmnNIT7hz5lYRJf5omQdrWBwL0Lj72mBIsRYcXIoutO3Ijt6ZcMl2bl3ImxDc7R
	 bOrtyfFd65ILPGkMwOQ4jxnxlNDHWBMpz2BQwOMT+s5ngDxtoRJlUmDlgIgcFl/m7qJVn
	 Ng9HmRFSX62Yfo57uUZMDncs7TA7XKCH1Tv5nzcT40HhL0PKdv1VHBtyggBgRnFBq5K9r
	 eiOjqfiFrsprEbeuHC2s9GPN6ML/0txJ+IwjY5GNSwo4ayQXA6pzPFkTmB+1xjIo3wu6d
	 pq+Alo/JXm0hLS/yT2ng+1sson3Y+X+twXyvmVraHRRouprbnUXrBncYPHV3EuohXYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302878;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=809YrP9E1JfdhMgNDMEfaD5+hugR70mWnY7e9opC9h8=;
	b=t/BAAVN71nyy33VZr8PeRwf5gzAEn5ZejoS91daOSvLhvOaDCPi+FOJnPx/XfAhgWyt4
	 p04NmF2GVOGbs2A5UpboGLECim+A0/L9OZ2/rfaq4m+DT0Llh8IloPs141YYhrCWUPejK
	 9/EqthaK0tO5psydAX9ya15mk1SBgoUYpiH8rvVwQzIqscZsIR1KZ91pFh+oJuEx0XJ3W
	 a6DmaLuIVx6/G/EQYYfsw3qAHoK/Zvjmi/dyG1UplShEhNdaqf19X975M/vTOQn3Ca2e4
	 erB4oQSG7F4gmhWsdP7fC7KoGdEW0NToJXUxak/kED4Vm075V0tQv5t+mMNz58kbgLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ioUmG1P4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Ek4h/kUD";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE4A8606A333
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 13:01:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE4A8606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ioUmG1P4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ek4h/kUD
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGe4x2692464
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 13:01:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	809YrP9E1JfdhMgNDMEfaD5+hugR70mWnY7e9opC9h8=; b=ioUmG1P4NyUNr+yV
	ZeCRsQz3EHNazk7DwB8eQMTO9a04Okzu8p7RsrzV6OjJ2v7H9yhfufOHVWCbFPFi
	Yv+XNp4KX0yD4H15EQDlQl8rjjhLM5awam0WU2hpk0+kOgtzKIiZeb4/d7H3a+M/
	Cyul60/9EL4eW9q1h7BTNzT9KKvOc/DkOvzfo3uLarQxG0zveCDSLmx/EjHYViUT
	0wXdRNT9JH3+DvLr09JkUo+O3t4svMHUNYgPtnUZncAx/e48eDyGpdnHe9XPZMDT
	H5fK6maS+i1mYDjbGWEHn7z4Pcxi6R9kN/HODYVO3uRpLQTtwbEX0xLjepISEPW7
	KmcLGQ==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb28g9vn0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 13:01:17 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7cc450e6e1aso565486137.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 05:01:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796302876; x=1796907676; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=809YrP9E1JfdhMgNDMEfaD5+hugR70mWnY7e9opC9h8=;
        b=Ek4h/kUDHFPZ0dFP4FOLlb3rnUpTzs598FQImRDmj5LjKaWWSlXhJPR1GZo2mjbysq
         fb7kTeTuFHfMKtwwm3dYdNn/PhWLWpmpC3aHM7q103emh4q2QN5cV7mv0HzZcDGI/V5m
         RFd/JtTokMXSicIPFhrheeXfSq6B9VnjmbTNcoB+oGC5ZmtE9qJZAbsMjf0VS9h7F9YJ
         68MKIxmCqX1GWPObMKhHPQwVlZPvWe/96deJV5zZg9WpuDGOX3JwWlYrOOOSrloktRhP
         9kSIhRqC2I0cSf0myePTX7kg0mNMpAJOYQZE8n5mVjH+aoYI2LhUOOFd6kuEhCPSKAaU
         lhsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302876; x=1796907676;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=809YrP9E1JfdhMgNDMEfaD5+hugR70mWnY7e9opC9h8=;
        b=QF8Fwn2XohrUNJWv9gXEtyuIP3AFqNEXgOC7VyLr+6jcby5ailw5lZmo72HvPLAVT6
         3FMvv6qoUJ/uZrXb1cGKrS/JYr+cC5CsbgIHmgFml7zllOKBpvbgMbm6XEAQlgiJ1v7L
         Lq+fxCgtF/KjgF2SJ0dJ4JSycco1SrhKZZNARfLuLbAhrGt5EsW+ljQjvubDWBg3xYFL
         lIJYAkSOyaJSpsdgMXhzQ0ba+SWo8Mo3IROfZccAIFwsYi3eUn2CjF7suNr6mU1rqB4Q
         VTV4k1nIoMTv9+42Epx0hAFqgLeXRw6iemrLtpEoSlDKnPHvZgYrNr+hO8I7SrNllhUF
         ldHw==
X-Forwarded-Encrypted: i=1; AL+hErFFkQX8xdupkRm4ZwwTu4278aZLZ8zjSni0fzum8Vis8vY14RTFqWbeBxJvQqqw12s44gaK3PC1QL1vCcI5@vger.kernel.org
X-Gm-Message-State: APuU4Z9F0PnqvuieYaJFV6e/gBJuXasGuQOpDoZvgmygRTanMgKF4WWl
	vVKf1iCWGcKZHQFbb2RbY8oeF9u9laJN+Lst5RxMRzLZpChjARk8UEp4yh0/VRp0rG+E4hBslYi
	iCRsschAq4Y1KUJhQbmpIRLqVdxmdWING5gfT8ZLOZvd43W8s971BAOY15cVYnRAlqD8w
X-Gm-Gg: AZFdTZdFtF/sLnTMXRUku16ZyIj7/qB0NLT700YE2jvbmxGKB6BfHjykKoAUtrlcL1H
	hN2T7ecxLIJNNf9dw8gtWtfFHYaKxXrPfbPxpNwi5L/qqnoH34lT8Q9+j7Dcw7sH0UUQlBfZ3Jd
	hv+AFdXUdY4O4UZFmM8ArqXTso9W3u5ZU4DJggGNEPNCK2vC83edd9e4aG2WRPKDp3NQMlMVJvE
	vnXhlyjtj43sbdyt8H6cROX3uqWf8+4gcIsrLOHhr2SpiEm1Qj2TxNWRLbjk3LMDVony8bwKHwR
	xrF9+0wZwheP4omczH12eDATpsiKHsr6Mz/17KF4+AeRJy1OLaQ+5hk0LNCgpixMRzMtCbwMvdp
	bEEO+EwsimMif6VeQ30IcUaPb7DIaQgM7V7/YqCzWnJRt8QYg586XVsFRGhDv3tciE8tVkA==
X-Received: by 2002:a05:6122:1803:b0:5ec:b681:f4ca with SMTP id 71dfb90a1353d-5f00f7cb121mr1173013e0c.4.1796302875857;
        Thu, 03 Dec 2026 05:01:15 -0800 (PST)
X-Received: by 2002:a05:6122:1803:b0:5ec:b681:f4ca with SMTP id 71dfb90a1353d-5f00f7cb121mr1172884e0c.4.1796302874964;
        Thu, 03 Dec 2026 05:01:14 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c52518a3c2bsm23809766b.1.2026.12.03.05.01.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:01:14 -0800 (PST)
Message-ID: <7355bb85-1219-4f0a-89d4-a656e0046ad1@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:01:11 +0100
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
Subject: Re: [PATCH v3 2/3] soc: qcom: pmic_glink: Add GIO pmic_glink instance
To: Fenglin Wu <fenglin.wu@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: David Collins <david.collins@oss.qualcomm.com>,
        Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org, linux-rtc@vger.kernel.org,
        Tingguo Cheng <tingguo.cheng@oss.qualcomm.com>
References: <20261118-gio-framework-rtc-driver-2026-10-12-v3-0-52d78a8f43ee@oss.qualcomm.com>
 <20261118-gio-framework-rtc-driver-2026-10-12-v3-2-52d78a8f43ee@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261118-gio-framework-rtc-driver-2026-10-12-v3-2-52d78a8f43ee@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: aYIPTvGtv9TWgjuMYknCdCYcm5Aim9LO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MSBTYWx0ZWRfX0rrMyexDiHh5
 +NWDw5zthRvf/b0DmGSogToS+webzq0DnO/faZDN1kb0VgMHz85pV4UHuco3QHc6LPdHpAyUe61
 GQaql7JjvLPpI404Q/IsItmn0xMksEv9oKqzKIvynWcA+MbFRVrE5JlnWIUqn7jCcVpXwsKFiR2
 lVB0gwzrr5PvZ+8NK3O3Pel+p0rtiCZkLD16T9T8WH8rc3N7AN3eXdIRBaIaDeQwFasJCdYFe17
 ezG++8G2BH8KAkglNSITEheOj3qJwlsc0DAUnyCX45waSMIvSnBVO+o8FEID49qRhRonaJn2YM9
 SvfwjqSC6waAnFT+cO+Vlk50/jx3lDG9QA/zmM5Y/x1r8O4SiMMPQB508iGpI/e4C907fR4A3U9
 yGkAdFi7FUB0kaCxFsJg96Ky+oItLwBiURTQW3LiKSKxN9DDnH+U9CuIorjIs45VeZZe1dRlMfd
 UuKvg8Ca1qyiHDcekPQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MSBTYWx0ZWRfX4Pj2dtNVFGGf
 EaAsUDrztxaKzuotzj65WQuvho0+/BmVBELNS6C4vHPtsaDu1gX8n1iRUPz/BvjHpZKyeayN+Ww
 1wZ93h+7MtRhKWt9kYrx6P+vkKaUn4M=
X-Proofpoint-GUID: aYIPTvGtv9TWgjuMYknCdCYcm5Aim9LO
X-Authority-Analysis: v=2.4 cv=Za+IpcVA c=1 sm=1 tr=0 ts=6b11681d cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=1n0vUEUMjG7EWCIgnYoA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030051

On 11/19/26 7:55 AM, Fenglin Wu wrote:
> Add a PMIC GLINK transport instance for GIO (General I/O) which is a
> new communication model used by the SoCCP battery-management firmware
> on some of the Qualcomm platforms (e.g. Glymur): it turns the
> GIO_OPCODE_BLOCK_READ/_WRITE requests and the GIO_OPCODE_ALERT_IND
> notification exchanged over the pmic-glink rpmsg channel into a regmap
> and per-alert IRQ delivery. It registers as a "pmic_glink.gio"
> auxiliary driver and bound to a new "gio" auxiliary device that's created
> on GIO-capable platforms.
> 
> Also, update the client_mask to additionally request the GIO client on
> Glymur, which is the 1st platform to support GIO. Even through the legacy
> clients (battmgr, ucsi, altmode) can also be supported using the new GIO
> interface, their per-client bits are still kept with the functionalities
> continue to be provided by the existing pmic_glink.* auxiliary devices
> using the pmic_glink interfaces, to minimize the risks associated with
> transitioning all of them to use the new GIO interface.
> 
> Co-developed-by: Tingguo Cheng <tingguo.cheng@oss.qualcomm.com>
> Signed-off-by: Tingguo Cheng <tingguo.cheng@oss.qualcomm.com>
> Signed-off-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
> ---
[...]


> +static int pmic_glink_gio_write_sync(struct pmic_glink_gio *pgio, u32 addr,
> +				     const u8 *data, size_t length)
> +{
> +	struct gio_write_req *req = &pgio->write_req;
> +	int ret;
> +
> +	if (!data || !length)
> +		return -EFAULT;

EINVAL

[...]
> +static int pmic_glink_gio_read(struct pmic_gio_device *gio, unsigned int reg,
> +			       void *val, size_t val_size)
> +{
> +	struct pmic_glink_gio *pgio = gio->drvdata;
> +	struct gio_read_req req = {};
> +	int ret;
> +
> +	if (!val || !val_size)
> +		return -EFAULT;

EINVAL


[...]

> +static bool pmic_glink_gio_handle_alert(struct pmic_gio_device *gio,
> +					u8 peripheral_id, u8 alert_id,
> +					const void *payload)
> +{
> +	dev_dbg(gio->dev,
> +		"GIO alert: peripheral_id=0x%02x alert_id=0x%02x payload=%*ph\n",
> +		peripheral_id, alert_id, PMIC_GIO_ALERT_PAYLOAD_SIZE, payload);
> +
> +	return false;
> +}

If this isn't going to be more useful, we can just move this print to
the caller of >handle_alert()

Konrad
