Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796950926;
	b=26WD+gkhftOCtMDd5Cgrd5/OFUW72gYgu+M9XWh3ttVbNIpZIjG7U57zTtYZU3fRlBry
	 o0DLI8aXy8hHifm2DaO4VlcdZHLPxMiArjQP9JEKuWg0UIn16gpXN6tI8bDEiVLe/j1a1
	 QGnTzNsr6UKl2g8s0FQ83i6CTAOAQ/dfkwNTfzokh3SINYkhN+TbLJG9dGDfVkCX5kd+R
	 zEg5zpnGSEwrP39ZRI/M3OQNkGxWfluJTnQq6SEGI+GefF3M5QAVNV2G5lU086EG0gUCr
	 Rx/mX6WzvJmGTze27IUZzFWEqhMn5Ev3Nuj616QiGSaRbqy0Htvhy0jCLXhMLHEnOgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796950926;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=84gYdTXYr7c/TQKXfchxiWwoKZn2m7o2NDDVivjmnZA=;
	b=vqUladXNv3mDWMpphIPJnqsN1PydH/b9akapwThXaVDAEelBjmr3H+neJtIUu7S1qtQz
	 ekRv5GUtz5Vl/99OpQF6eyD73l7qWWZ5WGKBINjGs1VhAw0ruXeuPqrRYqrytg5GVBEre
	 zMD1pfxBWUfEZockBolbxkNShx1q2a7hvGANAnaYVQsW40TTAx6tuw1M+jmje8DxLUaSr
	 IYzCQZ6IdJgqHJaooUxf9r1yc7hUvlbWR3sX2As2n4GHeXNiYiKxgubdzPk2+uv8QYOi5
	 hIL3G9LUI3oVI87/MMCEZMcoa2CU65RaFK62UxZTzVyIAFEvpJgwNZaAwNOSJXSreLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BG3apc5+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cjGDKUPW;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8896606A325
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 01:02:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8896606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BG3apc5+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cjGDKUPW
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAIjfBI1282474
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 01:02:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=84gYdTXYr7c/TQKXfchxiWwo
	KZn2m7o2NDDVivjmnZA=; b=BG3apc5+rgU2VWaeKuG0/ZwQ8mm9w3gF6UqY6zoU
	h1aDytgqPd/Cu9BE6sVIWe2K/XZUhT8/Xr2TpX16qIjvb3lwRFq3H4TyFgnn3xy7
	aMacs5xK3eNAi4gQya4kUz9seLjffjOgqvhz2m2HOvSmrvP8F8ZUFCf+Fg9ZS02b
	5a6idtJ6ZMYlWQ5XrI/MfErM1QEou2AFyyHtch+ljXnrF3XOABPPLK5GTNRJf/rk
	Vyq9DweC677Pz4pwykLLtkCkvu9NMpKf1GAQAmYf+MIfPfHHbbakVJnhUQwohgtV
	1fffI1RVonzpp7cE7dMEytOVyNjQBnMmVjSmrbRsbOr2VQ==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfw16b1s2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 01:02:04 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1383723dfddso656939c88.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 17:02:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796950924; x=1797555724; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=84gYdTXYr7c/TQKXfchxiWwoKZn2m7o2NDDVivjmnZA=;
        b=cjGDKUPWJQv3Kta6P6DpJd1CiMo9e+5h8i34YyXmyA4mDPeYKFcTJWXqdvBP3NQ2Mr
         CmZ7I5dHKvphqTlyiAErOZP2A2F3y6djxqEHSawX8Ba0+extkEmARIMjYvFvWh3Pn+Yc
         RUC/IIsrO1NqOpkPs1Xe0dghzkiC1oFoA1qGt+luabtNK+t8qZv37TnU0DBe8ra0ss0S
         ot4OkH9gxZIUFaU8B3KS7Dul48zjM2ZBp9xQ1DFu25OFonO7RrnUtZVzy23a3m/PwRVD
         vpdwtm+SoakynHjF8amlY2eg2VRtoomdMUSqHNBkMSyUDGVjPYPfzyO++a1gTGTPM/jo
         xeuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796950924; x=1797555724;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=84gYdTXYr7c/TQKXfchxiWwoKZn2m7o2NDDVivjmnZA=;
        b=iLt59VIelhkUS53W/K0VgO7/b4jVe5p+EeSu3vZMod7JgU0nBUewDNoGtkcp9O/Ufj
         ssja4Dm+vh9LXsgcHfx57xxnxMvXGiMMShy5YFFQUd9one63Uzyv6CgXTYdfPIj3Bs4E
         MuPE8+UILD/9VLEDcL+SPlb3kFNU4UK1DaeTJuF8s3M4P/uO85kfFLTNvcKEdRwlO5bk
         Z+pnnOskU1m239l7a+A+pAo8KtXhS/b6WzrOQACjgfcfenCU7AO037mwlZoK462SR4He
         7mAqhlXXoZC2CCTVtYaFu6RAVeNrFRY71Nyxqm7yyadjS3CeJT5AGPE2PShYCCZpopP7
         nw+Q==
X-Forwarded-Encrypted: i=1; AL+hErGrwK+0/9M/+yRXuFrw9JBhyvbQH+v6C/2NU/Mp/F+wA1Zda4q92gYghXhp/WsHdWXJFzLekrWonNSupuZf@vger.kernel.org
X-Gm-Message-State: APuU4Z80hKnCluGVMefExVwHl03IwBlzfiXzkpkbn0YdP75dq8UsmtHk
	FIwvC7LCWlzc5w6BKTBPAUluMYPmLJb3FvZBg72MYhgAGTl0ApLKjEl9jjDroNizxbHnS0fV8ZA
	43VOhJz1wMvZttOEfL45g0HJSV3+Nn5wgeudoV4VwGw2q+FgYT/EALTnVYKL439W4oFlw
X-Gm-Gg: AZFdTZe837OxRtGu286CVeZqRlbt0H2N16jjTTVwKCqWS23DU6/PUHjh24mv9uc5TZm
	g+aFYWmrycrFDItPbZ1JHN9mbUqGi12kKxGGnOsmPX2tQY6/uruDN4gm8PNdzX8tPGZd3hiRAiI
	fmzdU9QUV+q9isSo7G7PDHsLRcI+6BOaMzUYsKc1kfYTWY/XUKJipV3y2ZLqxQFz7HTRAxS9oHh
	zQAIHn4oQkhpGqntqYIHUFlvYKDRsXxC/B1H9ICQxgLA0z5t6BmqTbi+q+WBqh1nsmoac1NAyQD
	WxSHCTPLNZqqAednut4oDvb7uWUyqLI8C42YciDYnkozulvuBuAv15xr9bLnc5SJeJ5TvltYovj
	Bug72VYHaDLwrzc8YA98x1YDaEnWRKHYm+UjDnG5eY1gmKZ80n88NuIAfVzs29oOabstRV4NaSA
	U/LApFeUHJVjnhW1+hp5dEbYI=
X-Received: by 2002:a05:7022:7f13:b0:1b5:2988:eba7 with SMTP id a92af1059eb24-1b614f3474cmr1053481c88.41.1796950924010;
        Thu, 10 Dec 2026 17:02:04 -0800 (PST)
X-Received: by 2002:a05:7022:7f13:b0:1b5:2988:eba7 with SMTP id a92af1059eb24-1b614f3474cmr1053438c88.41.1796950923463;
        Thu, 10 Dec 2026 17:02:03 -0800 (PST)
Received: from hu-petche-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618941210sm203454c88.2.2026.12.10.17.02.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:02:03 -0800 (PST)
Date: Thu, 10 Dec 2026 17:02:00 -0800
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
Message-ID: <axtLiLLXTp3zLQNp@hu-petche-lv.qualcomm.com>
References: <awZoaJ6Wlfuxvuit@hu-petche-lv.qualcomm.com>
 <axDSf7Fdaht9Qd9D@vbox>
 <axFVN1Hexh9T9WmH@hu-petche-lv.qualcomm.com>
 <axIqBQ5A2xrEd4XD@vbox>
 <axTjD5Ha5j81qjRx@hu-petche-lv.qualcomm.com>
 <axcyYOwVbbxyQfiF@vbox>
 <axfCYColv0KJx9YJ@hu-petche-lv.qualcomm.com>
 <axiumpTbLkCCiywh@vbox>
 <axpkJd66_QLQirsM@hu-petche-lv.qualcomm.com>
 <axsuvhLSHacp7sva@vbox>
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
In-Reply-To: <axsuvhLSHacp7sva@vbox>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAwMyBTYWx0ZWRfX6iuLBoNuD+PJ
 IdF9QWQqhgarp639sHQ/gTg0V1Jm1s+FgBrr5XB1cccii7Cd8ER1jNcqqzjZwn7iXz4JDRRD44R
 kD77FPRtleAFYtoLuI+5H94ZzPN05RE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAwMyBTYWx0ZWRfX4P2wGx39/nLz
 EeBIeFUHLyaNTw0gLif6uQR1FcYcrkFK+TPLFdI0LBdxIpF+Rc9fcLnsF2uZIejdPwodnkvncRM
 wLlLAFxgyF4bcbfBBD+lR6x2KiS8+ixcrz1ONIuJSxPGryQii8KYroMHpO9SZN6p53lXwar0oGW
 pBmiQt9vf0QSEdVRCH4NLx7AiqbBdTh5l++l7HJ6WTg8nVLSi/qUHIMNSdXAoRCzj9HNBzcjcKg
 7v1/vTdgZudVfswib/O4j62Kzub0eyBXR/lD1BTKS0UifUx9PVr4GX/v5P+Z6SofdVXQjoOE66A
 djqEwCfMZuXYqh7GdXEfp4/vYmg0J+Kip9LgoMwSFaroJzyHG2vLWArAKCn+5g5nuPhSa6P4Os7
 ScFf+mX9dkRZKnjnZBrwdnxOjYjj8OxpThMlpzFZPMr5J8z33y7hjLNdEDXiIQt9OG9Wg89JXoY
 BGMSnssEs4bv+agEYoQ==
X-Authority-Analysis: v=2.4 cv=bNqDs/+Z c=1 sm=1 tr=0 ts=6b1b4b8c cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=-QgIsUAkWJVZ1cFUSf8A:9 a=CjuIK1q_8ugA:10 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-GUID: aMD-ELjj0zUc0a15Pnml-K8kuP93KVgX
X-Proofpoint-ORIG-GUID: aMD-ELjj0zUc0a15Pnml-K8kuP93KVgX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 impostorscore=0 malwarescore=0 clxscore=1015
 lowpriorityscore=0 spamscore=0 bulkscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110003

On 26-12-10 23:29:32, Thinh Nguyen wrote:
> On Thu, Dec 10, 2026, Peter Chen wrote:
> > On 26-12-09 02:25:49, Thinh Nguyen wrote:
> > >  
> > > @@ -2881,6 +2884,22 @@ int dwc3_pm_prepare(struct dwc3 *dwc)
> > >  {
> > >  	struct device *dev = dwc->dev;
> > >  
> > > +	/*
> > > +	 * Prevent unwanted system wakeup from connection detection when no
> > > +	 * gadget driver is bound.
> > > +	 */
> > > +	if (dwc->current_dr_role == DWC3_GCTL_PRTCAP_DEVICE &&
> > > +	    !dwc->gadget_driver && device_may_wakeup(dwc->sysdev)) {
> > > +		device_wakeup_disable(dwc->sysdev);
> > > +		dwc->wakeup_masked = true;
> > > +		return 0;
> > > +	}
> > 
> > Return 0 directly here may break below path, but it is tradeoff:
> > - Return 0 here let glue layer has chance to change wakeup setting, but
> > may increase system suspend/resume time if dwc3 has already auto suspended.
> > - Do not return here means glue layer may have no chance to change wakeup
> > setting at glue layer.
> > 
> > 	/*
> > 	 * Indicate to the PM core that it may safely leave the device in
> > 	 * runtime suspend if runtime-suspended already in device mode.
> > 	 */
> > 	if (dwc->current_dr_role == DWC3_GCTL_PRTCAP_DEVICE &&
> > 	    pm_runtime_suspended(dev) &&
> > 	    !dev_pinctrl(dev)) {
> > 		dev_dbg(dwc->dev, "at %s, dwc3 auto suspended\n", __func__);
> > 		return 1;
> > 	}
> > 
> > Except for above concerns, I agree with other changes, and I tested the changes,
> > it works as expectation.
> > 
> 
> Thanks for testing.
> 
> The return 0 is only needed when the sysdev is the parent (e.g. dwc3-pci
> on Steam Deck). Otherwise, we can still let dwc3 stay runtime suspended.
> How about something like this:
> 
> 	/*
> 	 * Prevent unwanted system wakeup from connection detection when no
> 	 * gadget driver is bound.
> 	 */
> 	if (dwc->current_dr_role == DWC3_GCTL_PRTCAP_DEVICE &&
> 	    !dwc->gadget_driver && device_may_wakeup(dwc->sysdev)) {
> 		device_wakeup_disable(dwc->sysdev);
> 		dwc->wakeup_masked = true;
> 
> 		/*
> 		 * Don't let parent sysdev (e.g. PCI) stay runtime
> 		 * suspended so it can see the masked wakeup at suspend.
> 		 */
> 		if (dwc->sysdev != dev)
> 			return 0;
> 	}
> 
> If that looks fine to you, I can send out the patch.
> 

It looks fine to me.

-- 

Thanks,
Peter Chen
