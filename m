Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719205;
	b=VXBOwlWdIEvuUCD4KJO4nrKK+y2RpDTyWYTAC3ZXqihEBLPx8TpnLMIX++sHKPbhd4QH
	 IKPu9JR81qTtOJAB5bhFR4PsWBHVKpHvYf/bBa/mgrqIY7+UusZqqa0n6J4AxSR374jOh
	 BTnN8q/m7fXDp+n9q+RYE87RHMHP5KFi59SIeqLOrhjU3OBPOWCWplGmEvdo8rE9P0rKm
	 Ej4LLAWCtHv47asjS0M09tjtTFpPxmNCLmlCSWFNg8XHHXfgsHYvBhoZB1d1jLUt3E7dr
	 hT5eRgrynr6yDjGvivbxt/uzsOzwVtb1xwhWbTppGdroNmJDBMJkBw8rPyv83Nd/tzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719205;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=SkTnoQ5Uwf0wBQlcsXA4KQlehad+KvHAsd280gKpYRs=;
	b=Rqc2dWiSM5Rrz+QtykGEnHak7rbek5tdx5rWFhdsmd5osI70HPENg7VnkeHFOCvSr2cb
	 IeELXx4wuT/BKD8/oDnsVrphAbigBUY+4KxYsZSgb5VoaNkq8PNYqGUt3MM8x87DUybQt
	 0hVZRLDNlGlEKTX6Z5IYuwhEUG1q4hu+0sjeFvi8jPUQcP4wQHFMKypugV5c60/4bUGr/
	 LRjPnAQo67f1+AmI62aHbEkGNVc1SBPvUjcivSlulj7m59i69KLXOCBYjRulFHKdL9dIO
	 Pm+ajgZXfv1+PdDlZ1FQPFLPhqd0W9zwV2erCt2IjGalGWCRz5ahq8jhoo6HguVSMwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fUhkLm81;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YsG6mD1v;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED67E606A68A
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 08:40:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED67E606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fUhkLm81;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YsG6mD1v
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B866rbr4098309
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 08:40:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=SkTnoQ5Uwf0wBQlcsXA4KQle
	had+KvHAsd280gKpYRs=; b=fUhkLm81nztJNYt1jILqlzN1MhlDzbYilxWUrMGZ
	13lGLY3WEr7Ygfsm6cKM7vfpjr+JuYcx2DoEOrP+AVOxT2y9PI0fWSRcUgLb/m16
	EDmI0iiH9HNYOls27UU2HckAbvpWoycnlC8sSPrCbGatnaDARKL0iXpvrouG+u6L
	gbmWaxt41sEZBCT1ZUs2f32ZCL9SCTZ4W+U4WiVn7axhiRn4n2vmUTCGCGPEHbDw
	MyWGXY8PPRWj7RnPJwKFPngYS671iO/08Y1+E9pqzp1UCsbn2IYnc0GQgVKuSScd
	m2PE5KMtNVBSPtFGAcZjSYP7Dfb2iE94zyccdLAZ3lOc0A==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je58fj43q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 08:40:04 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3869865a304so12346414eec.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 00:40:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796719203; x=1797324003; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SkTnoQ5Uwf0wBQlcsXA4KQlehad+KvHAsd280gKpYRs=;
        b=YsG6mD1v3rfCkjgTJOL1J4tnWdwpgFt8qfkYLIPn/dua0lCl1ZuZ96tILRFG/SMeHF
         jip6JDxe/vIYVrZH54R7UPWdDbH5kPr82HRBB3KlsUOxZdtSsVY8lE4masM3IylKMmrx
         bF7q+xEPX5wvhXNilrSXC3gH6JmHkTiuYQ+EBhfNI2LDIyRUYu7pZftJ89ghaS7cOixv
         4IlSkEpKkjK+11wz5che/qappsZw4UD47YbXKFKIxYW9IrNMk/mP5fv0gL4nLebHtGdr
         VA8L5G0MyBukW6Z21R4cTd3HtE3uWmvzxTydjdThFGMRnC+NrB1muPOnCAR5CsEjOkqO
         TLJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796719204; x=1797324004;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SkTnoQ5Uwf0wBQlcsXA4KQlehad+KvHAsd280gKpYRs=;
        b=qdZAkVrgXa5kovRtzdlmadWbAhxqWPtrPBCsu1Tpeq6yvegyUCNBv3gQlo/FmK30eo
         HeWFP+mJ5v17ibyZxYNwB4m8GHE4IJ0VaCNHBghxVdcElNUFapu1fFIeH1X2b8MdUis7
         bZquwAZ6Gf9x7cnEWU+lYxuX+WgrDiV+d8QnCfsKjVyU0Cx5qT621pyE4jmGL1x4i+VU
         pzuA5zDzOdE/eKhL7SgYC/eQSJ/7zJrTYSpuq7aA4j3HCMQHhe6RfRQD9hUxZrEU6jxI
         C4CoPXuP1bk7gmcRvms0O7FHJZy0Lt9bYm5MVOxfwH8BP/IIFE9Aa0ULPFhzjuw3DSuX
         hrtg==
X-Forwarded-Encrypted: i=1; AL+hErGJGKKTkbFbqTwTdv9zkMSyskwf49INDJ3O26gGbJ7F0veFrqHzqTBnpRdMjZrqLHDwKRCMr3qn17n6tPhO@vger.kernel.org
X-Gm-Message-State: AB4q+uFFOztmUkJN9aNVpVrOAImXVv+5bAVf2gvOxUfFZ8D9vaydq151
	cDLNCNAAcjAvbeXp5SPsMFJA+kASHAVZogXdvhN3Vz1PeuFuKELnTZNg6F2zOAk9FJVN1Cc4MXN
	MVZLGGc/LRTUGCWYLljXfPV+BVzzaAdpS9cbw+7r9HUk+2LApfwd1pJ/o6XnV1pqqVR7P
X-Gm-Gg: AZFdTZd1d4xB46QMtLKekOUKEBL5G0JMvSD+71fHaiAqdoK+H3goGgz1u8zsFX7rg5z
	JEDFVVtOKjk1roQwkExxT1orpyKLtRUJPbuTdBVQdQnCAnCcXxiKwtx0iaPQvW2Xx7gZIb00K5C
	k8s9yczgc0va4l3bRKeXf7B9Jpanv55hTLsRAZGvWH5e6cGuG5p6l/YhnT82JkgOcyvfvhZv64D
	9OssDylDKjnppJ2nTpxIMvFEk71Yl9UrUKYBKqJFlZWpic6YJ3GiCiWSmSyoUVAIf/s8aOL823C
	6CVnJ2QcBIkgWySBVqqX1fmACq2EX9R5e/c3kVunBepiIn7KyppZSJUPhDyptn9E1BFm5MF4ucz
	AElg2N92aeB2vVP5d+eQjaYuBPaJdgJXbOHBaoNgp/27kC2/mUOK/kMw3ZrI2F7sJGrQhSL+CGD
	2Wvuh+a6et82pCE/qXiMxH
X-Received: by 2002:a05:7300:dd46:b0:381:9593:9984 with SMTP id 5a478bee46e88-3875218c5d7mr12549288eec.37.1796719203496;
        Tue, 08 Dec 2026 00:40:03 -0800 (PST)
X-Received: by 2002:a05:7300:dd46:b0:381:9593:9984 with SMTP id 5a478bee46e88-3875218c5d7mr12549271eec.37.1796719202847;
        Tue, 08 Dec 2026 00:40:02 -0800 (PST)
Received: from hu-petche-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm77419631eec.7.2026.12.08.00.40.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 00:40:02 -0800 (PST)
Date: Tue, 8 Dec 2026 00:40:00 -0800
From: Peter Chen <peter.chen@oss.qualcomm.com>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Johan Hovold <johan@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Udipto Goswami <udipto.goswami@oss.qualcomm.com>,
        Jack Pham <jack.pham@oss.qualcomm.com>,
        Pratham Pratap <pratham.pratap@oss.qualcomm.com>,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
        Prashanth K <prashanth.k@oss.qualcomm.com>,
        Elson Serrao <elson.serrao@oss.qualcomm.com>,
        "cros-qcom-dts-watchers@chromium.org" <cros-qcom-dts-watchers@chromium.org>,
        "linux-arm-msm@vger.kernel.org" <linux-arm-msm@vger.kernel.org>,
        "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 0/1] usb: dwc3: qcom: Keep wakeup option default off
Message-ID: <axfCYColv0KJx9YJ@hu-petche-lv.qualcomm.com>
References: <20261110092157.2989350-1-peter.chen@oss.qualcomm.com>
 <avUMs981FKk7Kr3a@vbox>
 <avV0Y5dLG0HOD1ny@hu-petche-lv.qualcomm.com>
 <awT8VH-ZccQXmw-G@vbox>
 <awZoaJ6Wlfuxvuit@hu-petche-lv.qualcomm.com>
 <axDSf7Fdaht9Qd9D@vbox>
 <axFVN1Hexh9T9WmH@hu-petche-lv.qualcomm.com>
 <axIqBQ5A2xrEd4XD@vbox>
 <axTjD5Ha5j81qjRx@hu-petche-lv.qualcomm.com>
 <axcyYOwVbbxyQfiF@vbox>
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
In-Reply-To: <axcyYOwVbbxyQfiF@vbox>
X-Proofpoint-GUID: TbESRT-VfsCj3DALyLYp35tzBxdY25QU
X-Authority-Analysis: v=2.4 cv=bKyDs/+Z c=1 sm=1 tr=0 ts=6b17c264 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=-MlVcqyUy9f3GUnlWD0A:9 a=CjuIK1q_8ugA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX5dPjBltBcecF
 CtJwtm6xmn4tLo1Pxtr44HigQyPvLwgRFzzG38JBisntA12z5S4zWWuEYoYRAwlf9iKbt0Qw36F
 wQJxVAl84pCFoBfwVQmNKDKr+8DgtMs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX6a6/+aiIJD5D
 x+iC/ErZvjkqpZngF6NSwAYHcHI88VFI/8vIyXwOuNfJnfs6IPyATS7dlXXKrCmckVEycPCy22u
 qr4YxW/0WIk5EBbqYSQz7VZKVX3SeIv0r+AcXulFatKMc+9OGM434QCqn2QeypW7n1f7ZtQEtJt
 V9BJ352Gg1nM0gsLOaEsWvAuFmEym7+AJ31vlD+1JI9QOu1l1RYcr6cyc9sk34iDlzuYnANPXbN
 KLNUgdJcvL+xqrcjDOWYEafLp1HLatTleZ4/8nt832+A5L5XXmrphhbltiJmM1hnPlGYEcVqFl8
 Rxzb5FDfbbB/B6VKgUkzaeJC2/8suPVHtKh6vwXHOXA+I4k8MDo11Wd2YERkc4wH7nQnWJok8Gs
 4a3rRM3tfpGDxYUkSq/JECEnEtH3TXrkEsDIKjOk1h3C4J+jSki/QlkFzMqSCI2aJwODcF+UZFs
 tHTL1ScLn00B/020WUg==
X-Proofpoint-ORIG-GUID: TbESRT-VfsCj3DALyLYp35tzBxdY25QU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 phishscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080030

On 26-12-07 23:35:42, Thinh Nguyen wrote:
> On Sat, Dec 05, 2026, Peter Chen wrote:
> > If the sys_wakeup tracks default wakeup setting:
> > 
> > - At device mode, if the default wakeup option is off, the wakeup option 
> > can't control it at gadget start/stop, the wakeup option will be totally
> > decided by user option (/sys/../power/wakeup), could you accept this?
> 
> Yes, that's the current behavior.
> 
> > 
> > - At host mode, the user decides runtime wakeup setting and we don't need
> > to block any wakeup setting at code, and xhci follows dwc3 core's setting
> > at pm_prepare(), the sys_wakeup isn't needed, do you agree?
> 
> Yes for host mode. The wakeup restore in dwc3_host_init() can be moved
> to dwc3_gadget_exit(). 

We can't do such move if you want host's default wakeup option depends on
sys_wakeup value. When the gadget driver is bound, switch device to host
calls dwc3_gadget_exit() first, and dwc3_gadget_stop() later which disables
wakeup.

> sys_wakeup is still needed in device mode, since
> wakeup is disabled while no gadget driver is bound and needs to be
> restored on gadget start or when switching out of device mode.
> 

I still concern that if we need to change wakeup setting at code
for device mode, it may conflict with the value the user sets at
/sys/../power/wakeup.

Current situations are like below:
- At device mode, if sys_wakeup is false, the wakeup is decided by user.
If sys_wakeup is true, the wakeup is decided by code logic and user's
input (/sys/../power/wakeup) could affect it.
- At host mode, the wakeup is decided by user.

It is a little hard to understand and maintain.

For the platform who set wakeup option default on but have problems without
gadget driver is bound should be fixed at platform level, eg, keep wakeup
option default off, and enable it after gadget driver has bound if wakeup
is needed or some platform level judgement code changes. After all,
the /sys/../power/wakeup could be changed runtime and user still makes problem
occur. 

-- 

Thanks,
Peter Chen
