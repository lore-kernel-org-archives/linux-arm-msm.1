Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796179435;
	b=RYlU9aOqYHZDJD5Ill04Zqg+NB3foOpmAdIVoH8kELViY9rRsZYAOSPgPdbTtZmDlPAP
	 dWlhQ1IjJF61g3yEf6fVyIhGO0va5X+/OqkbQDeIT52k27vDi9jwhwbJKgGD/cUEHtGBN
	 rysPA+AVi4LE4Xd6jqijhuxWnirgAlUI8SQx02c7n9vAZLS7mTZxso9cOdL49xuqi2Rqk
	 VQDhgRAonkcet0kse+3AEFFA4FzUuYxZfOyIiZU7w8G8VAsp7Nv073W8kfwBJnSLxgquq
	 ELiMeKDC15At4j1ay7mHcZejCi1RBHGTlEeuStb9eJN0MhKGfZ3WOBD903cpA9WCldA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796179435;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tKyk7IEtQyNrk7AIm29TXshGbJjnqG5Dga1/MnODXQU=;
	b=0nD4xQFApQ2UpPprAVQR4Dsx6w279R9/S4JvsDki9yIXvMAPe4RiZ2FA4mIuCOlAiNbg
	 fWKhzNbQXxrMggCWQzLsFiwCWrNmTtEkvDD9ncqSFua0pqJkqJiAGyQ7RLDOqZR2vpo77
	 SEQgxmXkzOgeUanJ0K2wyZ7NRmDSOUeRtUuVGO90chI1MSmkxGFBl75GhVqW2V3gpFF02
	 793tVgA/wTPRgV4gXAcODUSi3ee9AjehtHm7ckMQdx4zc7OgHUN0Jlf3FScfG6Bluk7Yr
	 g4T5q6tb4HZYCeWiK865VEjwQU9QkvKikt3m0pM/cqccsumlq9qLj1WKsUZxEdRcTBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DuWCMp53;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LoD1+f8q;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 709E2606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 02:43:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 709E2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DuWCMp53;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LoD1+f8q
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1NV1SM1411885
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 02:43:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tKyk7IEtQyNrk7AIm29TXshGbJjnqG5Dga1/MnODXQU=; b=DuWCMp53BLRPBqA6
	QoUioT1ALTwFkjxrC75Z7Rr+dTAW/bYX2+jWcEPsK/ac/uTY6uG6o+b+ywP5KrJr
	Pjh0FlLIpAFHn7HuK3MWQC1cUQylqQjp6KnY0hw4p/MqqJhUi2rlcUeoDU2p3076
	fh6uHOT/P2lRbnkdixv+rYPcunA7HdWo9G7cnqBlmONeO2JKNKCTUBuumuOn//E+
	IMK7U8IHkYZTRFZOZk9uO7faqb3lTbxdPJshYIL+uRSmlIp2jGyRqzIgLsGoMHbt
	SVVyRqzRp7+eFLzFoznBSZKBJDe6uMwn+SCBBZb+hbr+T0z2+ebsd8t9IvLtG39d
	Z9KYpA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja5p9h3p1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 02:43:54 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-3854627c1c8so16025916eec.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 18:43:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796179434; x=1796784234; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tKyk7IEtQyNrk7AIm29TXshGbJjnqG5Dga1/MnODXQU=;
        b=LoD1+f8ql0DI2A1mduQDcTe1+jP4klcuHzV9wy41UJTn7E3Xp2iHQmEipTxSH5FC00
         NUKCSHHjVr4BNPO0EjgcWoyRaAV6p9G08kePDpz2jX+Yag0prR+9oW4yODHArKEyqdPw
         VcjT/6BMfBiPzASEYltm1vVibICJgz57ss839YtCuz6iKSw6pnTbgr5OnnE60O4bza6E
         7aRzziPqrByAXRPvTNYg5I0V/hAKheFjH1d7w4wQW+Non8nDBHg6hwThmqsnjXFG3RUY
         LwUbPEAKuhV4RNA/7R+9AZl5zbNv/0J4k+1qirZQOnR+erui43WiCU1owDYmZkjGEnWZ
         SyFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796179434; x=1796784234;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tKyk7IEtQyNrk7AIm29TXshGbJjnqG5Dga1/MnODXQU=;
        b=JxPPjdnbjPHr+7lIvYFSrEX+1tyszxD1qFuqec/NnWcQQD8mQDlhvbYTdOYU/5V66Q
         8u4cQ/L4NfSTl3Dwy7gblxPtBipkgrg3fxAkvNTrB3wj0VoZg7QdCJpq2Cv5fDVaUUg/
         q6B0dYr6I7IwOS6eicHfjXSgIjbgdLCT/mH/C6m1d35TUcgUaMUimgjhxPPlOpDPNpUe
         snQqb1mf2kA0WZbweVNIGfZm4smAd+DDEP4V2P2/0CKnaBkE75jyY8h6Z4oYJ+ACML/4
         x5FwQB+bnYKcdbyoUgHVDzZzuFeQ9aSwlRaLUUmPzSnpHsVz36K5PWQvGtDheICx1Y/E
         SN3g==
X-Forwarded-Encrypted: i=1; AL+hErEUN86zFTklBjNEDB2iNmCJRWSp29zeP1LF2O6RRy6mfbzhl2H2unv0b6jBgI9F4+qGD9SH98Idd0H0bmyP@vger.kernel.org
X-Gm-Message-State: APuU4Z+hdFADBEBs7Fyl7KlXyZue0XCtBWhgQ4fgqiQAXEOuaUaMyle0
	eei3bOdcNujVbj+1imnk4omXAAq1SthIVrVdh1DPB1+hagQ7IM+7zTkUww6YndnMnj9MdOgQq1E
	KdNtOguv9wfLc+N8EI1cbBrpgq6XK6XojXgN8J7aQk9uY89U7Vk8LE6tGDh/i6kovsMrq
X-Gm-Gg: AZFdTZeBKPbs7jJQkvEXjlZeS+PEv9QoeUk/o8Us5CDmF6FAsXAtCzsQh78Q8kqogd6
	/fEhHj7uCbu05YayLyZx82aXR65rp9IHohy9I1SxYesz1T9AzDrEgVKsCr9UvFEWxW5ej7L4wfc
	Yw1QlBXu41Bb8Cdi7lg76OYdAbP+h3wABcpLmGzzLuE0CBb/QzPqgC+UaZN2lBwTZ224k7xcOll
	tyPVa7/3JVgBvybrQSO8+iCxqOY3yBmbjX9c50/ldDbsrES+z4kG8COhN0nrs7BxmCjKxqSlVH6
	bb9z3PRA/DwFdIUDenPFG/JW0nlTFDWwWA4ESvzSV5Y2xT98TpoFWnd/1bVLDAB+IBELpD/6gUK
	oO8LTBuNiTAjB34oWMgCoxqbbqeb9X36zmiaJKijKGLqtk3PqultGcnTAMalzIHZ/ZfoGXSeE+t
	7RH4s8SGzuamN/9lYk5VnR
X-Received: by 2002:a05:7023:a47:10b0:1b5:c3a2:fe2 with SMTP id a92af1059eb24-1b5c3a211b2mr1882665c88.17.1796179433930;
        Tue, 01 Dec 2026 18:43:53 -0800 (PST)
X-Received: by 2002:a05:7023:a47:10b0:1b5:c3a2:fe2 with SMTP id a92af1059eb24-1b5c3a211b2mr1882635c88.17.1796179433344;
        Tue, 01 Dec 2026 18:43:53 -0800 (PST)
Received: from hu-petche-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55682d301sm91573305c88.10.2026.12.01.18.43.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 18:43:52 -0800 (PST)
Date: Tue, 1 Dec 2026 18:43:51 -0800
From: Peter Chen <peter.chen@oss.qualcomm.com>
To: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
Cc: Val Packett <val@packett.cool>, Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Pratham Pratap <pratham.pratap@oss.qualcomm.com>,
        Jack Pham <jack.pham@oss.qualcomm.com>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC 2/2] usb: dwc3: qcom: Vote ICC DDR bandwidth based on
 connected device speed
Message-ID: <aw-F59JR3R6mpor8@hu-petche-lv.qualcomm.com>
References: <20261130-dynamic-icc-voting-v1-0-1a05a5320adc@oss.qualcomm.com>
 <20261130-dynamic-icc-voting-v1-2-1a05a5320adc@oss.qualcomm.com>
 <8ce228b8-b148-4454-866f-64099c34e9ac@packett.cool>
 <bd837393-0a50-4239-a80f-876345aecbf1@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <bd837393-0a50-4239-a80f-876345aecbf1@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=Ft6QbGrq c=1 sm=1 tr=0 ts=6b0f85ea cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=KCRZXUQsBYKcnWTNLfwA:9 a=3ZKOabzyN94A:10 a=wPNLvfGTeEIA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAxMCBTYWx0ZWRfX6hgDnUs39Fis
 Dq99fntWv1heVYmr34BEx4kA9pvi1oCOVcX9vGM1QWNLkw3D6vZnEuMSP9edhScQ6f0OTnbpaVv
 PE0IV2DVHSrmD0IyvFTltihCxP082kE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAxMCBTYWx0ZWRfX2rJajs2V8c31
 z61adOXU7Ptzd6qV8vHw1ynwaCFATP7/fmnbr5DPK6G0ELG8CQq9kwFemrpyLuFvV/kuI/sRoXy
 y5lpZ4mCNjXifXDROC/hXJQJ0GvwGCq+ErKxHkpOS+CQmxbisCrOekTeUWSbb7bUUsW2gHUjhsu
 BcCnf0s/cRb4HGAHUr+AAQjIptDBdmVyK2OUhohr+WCNix0peg9eIGTGU3H4fq4GsyA8Sig40aU
 DgaJ4/LxZHWTOsPJlRNp0vfSb6zv5hTwefEfLYaSkbJBTZIgJ8OWVwSoJeB0jd99uwZS1nF1B3r
 yU2cUGFVdKtpJNnBAnaaYlsti/UFnxwNPSS9vjM9RiuAFNUNpiOI6P9Eo4EOt4rax1rFnEh25j9
 dJcd0kOArd2GbqWMpGe4/CVwwKTLSUp2egqp0oU+pTYcw7OyjqQzwapAnQZh19Fl5Zf70fWvaso
 YUVNNVUc1896eMrKGDw==
X-Proofpoint-ORIG-GUID: nipY683rBaHuOQ5kv4e31nvkyMXGtLGB
X-Proofpoint-GUID: nipY683rBaHuOQ5kv4e31nvkyMXGtLGB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_05,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 suspectscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020010

On 26-12-01 23:51:17, Krishna Kurapati wrote:
> 
> 
> On 12/1/2026 11:28 PM, Val Packett wrote:
> > Hi,
> > 
> > On 11/30/26 2:41 PM, Krishna Kurapati wrote:
> > > In host mode the actual transfer speed is not known at probe time. The
> > > DDR interconnect bandwidth has historically been voted at the maximum
> > > (SuperSpeed) value unconditionally, wasting power when only a
> > > Full/High-Speed device is attached.
> > > 
> > > Add a USB notifier that fires on USB_DEVICE_ADD / USB_DEVICE_REMOVE for
> > > devices directly attached to the DWC3 root hub.  On addition, inspect
> > > all USB 3.x root-hub ports via xhci_portsc_readl(). If at least one
> > > SuperSpeed connection is active, vote SS bandwidth, otherwise vote HS
> > > bandwidth. On removal, drop the vote back to the idle/unknown level.
> > > 
> > > [..]
> > > @@ -749,8 +828,12 @@ static int dwc3_qcom_probe(struct
> > > platform_device *pdev)
> > >               qcom->current_role = USB_ROLE_DEVICE;
> > >       }
> > > -    qcom->dwc.glue_ops = &dwc3_qcom_glue_ops;
> > > +    if (qcom->current_role == USB_ROLE_HOST) {
> > > +        qcom->host_nb.notifier_call = dwc3_qcom_host_notifier;
> > > +        usb_register_notify(&qcom->host_nb);
> > > +    }
> > > +    qcom->dwc.glue_ops = &dwc3_qcom_glue_ops;
> > >       qcom->dwc.dev = dev;
> > >       probe_data.dwc = &qcom->dwc;
> > >       probe_data.res = &res;
> > > [..]
> > 
> > Seems like it might be registering with a NULL function ptr or something?
> > 
> > CONFIG_DEBUG_NOTIFIERS's `!func_ptr_is_kernel_text(nb->notifier_call)`
> > check fires when busses are probed upon booting:
> > 
> > 
> > [   17.606811] xhci-hcd xhci-hcd.1.auto: xHCI Host Controller
> > [   17.606825] ------------[ cut here ]------------
> > [   17.606826] Invalid notifier called!
> > [   17.606833] WARNING: kernel/notifier.c:80 at
> > notifier_call_chain+0x80/0x1b0, CPU#0: kworker/0:0/10
> > [   17.607029] CPU: 0 UID: 0 PID: 10 Comm: kworker/0:0 Tainted: G     W
> >          7.4.0-rc5-next-20261130-uwu+ #250 PREEMPT(full)
> > [   17.607034] Tainted: [W]=WARN
> > [   17.607035] Hardware name: Dell Inc. Latitude 7455/0FK7MX, BIOS
> > 2.13.0 09/19/2025
> > [   17.607037] Workqueue: events_freezable __dwc3_set_mode
> > [   17.607045] pstate: 61400009 (nZCv daif +PAN -UAO -TCO +DIT -SSBS
> > BTYPE=--)
> > [   17.607091] Call trace:
> > [   17.607093]  notifier_call_chain+0x80/0x1b0 (P)
> > [   17.607097]  blocking_notifier_call_chain+0x4c/0x80
> > [   17.607100]  usb_notify_add_bus+0x28/0x40
> > [   17.607105]  usb_register_bus+0x88/0xb8
> > [   17.607111]  usb_add_hcd+0x144/0x4b0
> > [   17.607115]  xhci_plat_probe+0x4f4/0x6f0
> > 
> I did hit a NULL ptr deref when I was testing this but i fixed it before
> sending. I did test this on standalone (dr_mode==host) and (dr_mode==otg).
> Will try to repro this particular crash and fix it before sending next
> version. Thanks for reporting this.
> 

It probably dues to Bot's comment:

- [High] usb: dwc3: qcom: use-after-free of host_nb on dwc3_qcom_probe()
  error paths

If the 1st time Qcom USB probe fails, it leaves a stale entry for block notifier
chain, and when the 2nd time Qcom USB probe executes, it will visit that
stale entry.

-- 

Thanks,
Peter Chen
