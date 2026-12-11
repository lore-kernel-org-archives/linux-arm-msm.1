Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981131;
	b=S37i6Sej7QACsq7AVg80f0fL79e6k2+4pUOOM9KgDSPmggB0RuaNvqPXawwOycN6pW35
	 7q249CKNtZOH6yFWUIc7HW6xExKVkWBRf03OYxVn/1tTaEAXZZ+DvC4nYWxz+TfetRV4l
	 5LhLntTg3Ld48siryslY2+Cl1J4HfEvZuT9HnR4Dl6j9+0wcagfa5xJQyeivUwh1ENAoy
	 JEFtrYqZ4A0Halsl+V3Sno2LfgGmbJ8hhcplX9XXYd4lygJfIIaIpdvimsPFpqyWWZI6D
	 1DshH14jxJiaeLrw4M+WRPI9WyeU1mgdRr5YAyB6241DSsM0DY7BmsyRsmnz3UeNKng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981131;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HSMgL5tp9GrdMNgYOlwyps+zETQVVkggSbMWEJBfM+k=;
	b=3CCtzUzNgLUaPhKHSPcCDFfkg37y2204hZIdnWpXGvUAFoF6sVMKrqdSmNHr1IVp0h91
	 PAlVPvKsxG2g/R39SDC2hRlL+jNLlO4PdSy2ryUgIbi5ghM8W4bnHMtLqi+t/SLqM+1JO
	 N5CN8v+aU3uR+jgpqeacDe+wCAYCcCKeo9nveGzuhkj0JYQeidPJCuRnK2v9aGEId2LhU
	 bN+w9ny174Okm/DBaYiqogoEJ3cQOislf3/rN3BuZq31AzeRbZBCQjZPRPeWu/byGsWGH
	 jykGQhH7tISKAUB3eVjlwkpRVFKxkOP4fTsozFrrMAHzE1leUfY83Z58WzyHBSYlsEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Anj5zBJD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Tr96La97;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C062606A31D
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 09:25:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C062606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Anj5zBJD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Tr96La97
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pFSX3882356
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 09:25:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HSMgL5tp9GrdMNgYOlwyps+zETQVVkggSbMWEJBfM+k=; b=Anj5zBJDW3YSNOXv
	lPIw4j2xNRr/Jj0YWPxqRp0zgXQtrKmYLPhu4FfJaQ/lPPcLo/kiWHY/5zzNFA6U
	bmDorwd2bhp7OC9DOg0BBs54wBJy3a/ZxWk7I5fw88GFGgZus3ZlxH7S56WPzXDE
	LD3R5I9kp5nsdhG+FvPNo9AkwHt3hN3kkRbBJM4l/0FJYB4iF8ttxHC8G6JXY7E1
	QNQsvgTP03JHM8nGXB3yCxJWzZilpyKw8ERfP1lLfLG7iQbWF5fd5dupTnn6sLTu
	hm6XcQJ6gGm1JrEWEOkZ9OYXAE2tI2OWjfjuYCXbW19jHumIRmzq3AGg1dFv9UsV
	fi2b/A==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv0nqs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 09:25:30 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5360b8cf8f5so1964661cf.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 01:25:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796981130; x=1797585930; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HSMgL5tp9GrdMNgYOlwyps+zETQVVkggSbMWEJBfM+k=;
        b=Tr96La97xoKtO7xYGXAD+PpoK8HmLSSvNPxrsfRMTJKZ0Pjs+023lE2Uk0ZbBPL0i/
         n43CXuD7tFijucWk9K2Q6ly8pgXiDPcrkF8955hF7h/bpx5bRIkvsHnEXqKjjvpeGkuM
         P+UWIZ9lIrYw//xBTm5/9WdeZmEh2JGg1b8cQfcEQddrp6FU9PBstyFgcxRXNz1tx2jW
         qM2+A8sixphA6EjURzvvBEKxNmvu/6biYn6j5RdjSP8ew6/TAajRKOxAKqYDzEY9Cpc8
         v6g2O3w4rJmWmaaHRitXSO8zIvFTkZAq5BopIq2SBPgwyia0jJPB6WPC5+Jt7zF6jBn3
         +uqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796981130; x=1797585930;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HSMgL5tp9GrdMNgYOlwyps+zETQVVkggSbMWEJBfM+k=;
        b=QqXQWSV715ePpYEjU1IRSHHhcVoMaCP5u66BRwS76zXKe5hKjh80qfr7ZTPhmIxEMG
         7Az89GxrtwIZjOCQliqGQ12u49L7cZv5tPuSnx0if/ERepV2R61TDLtFN/S6wzysb8bZ
         teh2fEAcTWZZjl3WzBtlcmQ5GBjMQnlnNLEV4H3vrfBhNEGWkNkumkPg2ZXkcNjWA7Ms
         3lhzcv7o9QzkSElYl4el7PKARS+yBT03iz/T+v+itm2rI21ZRvbuGBTLLNxZe/AXU2Fo
         dwRgMJ5nifnh6jNV73S4kALdrVKxCGDWiYuZSWkXtqc5RIGaPl8SLKCcfN9cS15apEiN
         PldQ==
X-Forwarded-Encrypted: i=1; AL+hErEnJeBwMvcQl/UILjR/5uXvaR/H0WiaIGrC0nYCSNcsYU6f0kiJ5JBXnInywQmUHhn8LIVtkRpbtMvfUN1c@vger.kernel.org
X-Gm-Message-State: APuU4Z8/R1Wvebq16ZCK9ZryF23d1FwqT92wFteITP4b9Lglqa2covn/
	HzUWqQ7/cDBj9DbKMjDezGQk3NuZ0oExnLZiUo6ffCsPerwj/iHcGLKpdFQtZ6ap2kLA2FW4biF
	YQp9XVHM0sIJIatjJdWG84hWREHfwIyoSMMN4Md+FsHPmSEY6Ntuodg5j7Z217eUnY3+quTU8nJ
	RF
X-Gm-Gg: AZFdTZe1IhWO671y1X5oPstQr4JBS+wuKX03J7cRRSnFJDNba7OCSRf0PaN+v5wNoBQ
	CaXGVTKnnj0l9pxnUcj71QllXr3ZtHYQAhAtnZvinf/FqA1uBdjE0In00IKZxlG+4D/2wJTcq9i
	f7mOgp9KIm+yrI02TEHljqyEGtdc3nAin7OfDKizYNg7lJLYmg+7KNYqpsirXFhnySD4xF/O3te
	P7tIFgwuO7H+R+/v259qne9XgFSROi6S4SV/Y4yVhUFl7spyvr8rhje6WlYRuNEvEZzEoMAvelD
	eDF8yNwvzT8BXGgoti6oEgpaEPqufnAOqhGQEKj5rmWqstAb++0PfQ1EBjj8KvmDmIuPLROLMX9
	CJNab1nqS+ypO4RyDQFwDSnvjQxQ3mkjPGYGoq3B2PPRh/PL1/17EGs8iAmY8DkeRQhnPqbg=
X-Received: by 2002:ac8:5316:0:b0:55c:395c:610 with SMTP id d75a77b69052e-55e990f592amr34067551cf.4.1796981129457;
        Fri, 11 Dec 2026 01:25:29 -0800 (PST)
X-Received: by 2002:ac8:5316:0:b0:55c:395c:610 with SMTP id d75a77b69052e-55e990f592amr34067351cf.4.1796981128907;
        Fri, 11 Dec 2026 01:25:28 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0950148sm62025866b.29.2026.12.11.01.25.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 01:25:28 -0800 (PST)
Message-ID: <f6a8db8b-3c59-4f42-bf6f-9e81cf71b8be@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:25:26 +0100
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
Subject: Re: [PATCH RFC 2/2] usb: dwc3: qcom: Vote ICC DDR bandwidth based on
 connected device speed
To: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Pratham Pratap <pratham.pratap@oss.qualcomm.com>,
        Jack Pham <jack.pham@oss.qualcomm.com>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Peter Chen <peter.chen@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261130-dynamic-icc-voting-v1-0-1a05a5320adc@oss.qualcomm.com>
 <20261130-dynamic-icc-voting-v1-2-1a05a5320adc@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130-dynamic-icc-voting-v1-2-1a05a5320adc@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: frmvm4k36uwyHHiUxorHHVj3eWWsnXwF
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1bc18a cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=qPkezbjOPLS6eTqCB68A:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzNyBTYWx0ZWRfX5irLCNDjdkL/
 PeBhu3LrCwRn7w9PH7xVXKrTP3oBekeqkGD0vwFHowtOJiBwCwzvBTBXbYzcbbYPwjb6LBg1Rbr
 c2vZgjpIkDJREk7YFBDG+tayemFK+P5Y7UU/u603tc24kwOXRzvmsW0IO/2fARraZQGyqYPtxEp
 kzXZutDVkWCjlCF6eEFybSxv/2sU6TBK/cpYBz9tvtcFxwvfL92PBS8olMyrjfn6MiJG1IBAno/
 k+EPo/eDpIPQVw/fFpfWQb88BDz68qnC98CtKBNhAneRQiy+qxD9wiolpbYrD0Q3bBJQe+9hfem
 iGFxRV5yT6JO9WscHNeSdK/d3fkkvAadwGklM9Xu1Ds6EKY7xBI3/TA0dgWIbEqMic4bmNxxFmt
 UTOoXFPeZOoe+8hxI/US3RGxAZlztDrr+xogEX9IeyPkFy7ULcKSES3FtVbIg2AQzWWOi9rmT64
 fFfc4Mem2VeHE1RoNQQ==
X-Proofpoint-ORIG-GUID: frmvm4k36uwyHHiUxorHHVj3eWWsnXwF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzNyBTYWx0ZWRfX4ABFYnsuRGh2
 jzi7NJqKy1FlNx81pLapL9j0gyIjkB/8AuHuw6RXFeTxqJX9EWuCPzTrgHH9PAunSZ1CHcxRgOF
 d1XygfqOboDxdGaIVafYfBL7FC3JJSs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110037

On 11/30/26 6:41 PM, Krishna Kurapati wrote:
> In host mode the actual transfer speed is not known at probe time. The
> DDR interconnect bandwidth has historically been voted at the maximum
> (SuperSpeed) value unconditionally, wasting power when only a
> Full/High-Speed device is attached.

Currently there's only HS/SS/UNKNOWN - should we have a separate
cases for the various sub-flavors of SS/SSP and FS too?

UNKNOWN maps to SS which is.. a good safe default, but can we
perhaps get rid of UNKNOWN altogether?

[...]

> +static int dwc3_qcom_host_notifier(struct notifier_block *nb,
> +				   unsigned long event, void *ptr)
> +{
> +	struct dwc3_qcom *qcom = container_of(nb, struct dwc3_qcom, host_nb);
> +	struct dwc3 *dwc = &qcom->dwc;
> +	struct usb_device *udev = ptr;
> +	struct usb_bus *ubus = ptr;
> +
> +	if (!dwc || !dwc->xhci)
> +		return NOTIFY_DONE;
> +
> +	if (event == USB_DEVICE_ADD || event == USB_DEVICE_REMOVE)
> +		ubus = udev->bus;
> +
> +	if (strcmp(dev_name(ubus->sysdev), dev_name(dwc->sysdev)) != 0)
> +		return NOTIFY_DONE;
> +
> +	if (event != USB_DEVICE_ADD && event != USB_DEVICE_REMOVE)
> +		return NOTIFY_DONE;
> +
> +	/*
> +	 * For direct-attach devices, new udev is direct child of root hub
> +	 * i.e. dwc -> xhci -> root_hub -> udev
> +	 * root_hub's udev->parent==NULL, so traverse struct device hierarchy
> +	 */
> +	if (udev->parent && !udev->parent->parent &&
> +			udev->dev.parent->parent == &dwc->xhci->dev) {

Please align the second line to start under the first udev->parent

> +		if (event == USB_DEVICE_ADD) {
> +			if (!dwc3_qcom_is_ss_rhport_connected(qcom)) {
> +				dwc3_qcom_interconnect_set_ddr_bw(qcom,
> +							USB_SPEED_HIGH);

We can assign a speed in the various branches to make them easier to
read and then at the end of the scope, call
dwc3_qcom_interconnect_set_ddr_bw(qcom, speed)

> +
> +			} else {
> +				dwc3_qcom_interconnect_set_ddr_bw(qcom,
> +							USB_SPEED_SUPER);
> +			}
> +		} else {
> +			dwc3_qcom_interconnect_set_ddr_bw(qcom,
> +						USB_SPEED_UNKNOWN);

Won't this result in (when enabled, anyway.. which is the goal)
upcoming runtime suspend that will quiesce the vote regardless?

Sashiko also has some concerns

Konrad
