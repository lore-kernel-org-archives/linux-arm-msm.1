Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796530965;
	b=Kob68B0xQnrqGYuhIMKRR/JiuMnmNmbqFb+HhIyVV/qTMANmYfQTL3aeyQUcniO5+QL0
	 EGL7G3vrYUjZICdMGEOodvsWk4uXman4ZTPxYCIcqe224eIh6n269v6Qfb0lWFmF4yjox
	 EvM2z7zcS+bFoBhg/4xn6Rj3h84FtMR8tj4mu/ecsdprjimJpffGFywCj+10+vE+gjD8o
	 w65ZVU+e6f3towh6ct2q5BE1r0X5gSnUGswAmi+W+fDiIK03HcwsfcxkAeR7G+0ypUDbF
	 iS2BqyVoXGgypg22lchwspVkEaIRp8wS0dfu21H4qZcaafz5K5SolZuQJNoQncIiweA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796530965;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NsEFRpRJ4Q+4eeePV8WgUomX6e+0bl8Ongbu9Gh090M=;
	b=qKaFEJJwipVJcTmbfEkCCQN4QgvL4xZf6lrAUA8/dpzAzVjolCXiV+VRuyA5baXrzGyH
	 HLaTB3tIif3+LQyQO0P+yfsKeCTnKa+8gDJ6qbKSUkT4hhVeZ8ahCq3Z9/VWdaNiFM2NM
	 W2m9Wgt7AfFJUEB19MwSD19+2rFAiELnI7ZOUD4o5xmSjy9nvEMOE8x0CAC9i6yTNGj15
	 t3CnOe5L16dDjOj9fxYEN5/vsQ96qsVG1jASn371Drcho2GGntC7mLh6bWxIQ9x//QxsC
	 5ZNqYiUqHWNrKgUy9rbyN3gfHUbkqwBDFMpAgpdkxq4hemRMcdOU5vZ+Kkz2fLCjLkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hzBEM9rQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="CvP4S5d/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CB6D606A333
	for <linux-arm-msm@vger.kernel.org>; Sun,  6 Dec 2026 04:22:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CB6D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hzBEM9rQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CvP4S5d/
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B63Q9Na3300441
	for <linux-arm-msm@vger.kernel.org>; Sun, 6 Dec 2026 04:22:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=NsEFRpRJ4Q+4eeePV8WgUomX
	6e+0bl8Ongbu9Gh090M=; b=hzBEM9rQHQY7R7KftxGjLwrvAYKrOO5807FNijf0
	MwWNSKmNbEZfQN9WH4SeE1aBsrVvHG9LgGLnSOWMaf6PET0LhiL2qjFS10PITWFH
	maM+sfgjaKeU0OJmqYR2z0kFvRoJEY0jue89zCV9M42Ck87uxJpg6shPsp4aHhwJ
	P8VdJonM9HKbs2mo2pw9/JtEOpPbv0toY2uJgOIwSyshWDd8Lxj8F5pyUlgM0Fe/
	GsCwv5w1nhkXl7Hl4hPhqCjTc0aqpl/S40vQZ/blqbsh3yZtP8hwZzMUQI5IwrIi
	8a1m7ub1g6a1nGeYkuwwIPkvBybC9WhmRvWshYRn/+XE/g==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjtjtea-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 04:22:43 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso3443363eec.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 05 Dec 2026 20:22:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796530963; x=1797135763; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NsEFRpRJ4Q+4eeePV8WgUomX6e+0bl8Ongbu9Gh090M=;
        b=CvP4S5d/b8WADkNv4Tk5Qxo/DBzZTTNV7pDhZlKRrkWb+QMd9BGBtmaM0711xCJofv
         t83PG87mHolOXIBkfrMkMfLqQCkNEIapffVuDwWuZiExRJq67UfT7H94j5E94u6dyaMZ
         LRorsgwpntqcWMB9M2UF/BCyVMUmmYQNP68attkcYMdZsCdZ/FUFfo0Rbax9Ryrqgf6H
         aMBK2S+mnwuFNqV7K78RqdLWcNoAyGfNmSdmZ1SWhfUAwBBDMCok9CubexLZ33ZOQhCc
         4Ssm2ZW/EFSKDH9P6PWBYBXHNnKjVwv8rKw3KxZbYoMsXqWkTEYr0mH91Cv0l1JM2fz+
         tlOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796530963; x=1797135763;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NsEFRpRJ4Q+4eeePV8WgUomX6e+0bl8Ongbu9Gh090M=;
        b=gnR54M5J5Apq0qSzj+2157T2qsNiMM+EMufugyyV9Cx0iO1Ye6TZC8SB2wMxQrMK7b
         RCQcAp/yKr0YDkFhIkboqj+X+ubvpQMQxMHM+RIm/30JyjIMmWZwwhq53RlIATW6oKkl
         eD2Kh8dprRNHAEiTxxp1dGLg6LrWWpeN8snjh49Kxn01dF9uDwjB5Rz72CbO0va6UKJY
         ZuLJGojhDA1W0wN9Du9we4W1AYZLa3L7/QFNcJGwaMFPK93rErZmHPROPGkgzDvcl9WS
         XsqyHAuZaGZhRPy2eM983Wdf4KeO8pNAsOKp22+FpLkd5c4f97cZIW4JZ4PKkWI7NEGe
         MXng==
X-Forwarded-Encrypted: i=1; AL+hErFsCscQ5kfUI4ArT0GmnTJD3asm4qwpZnxTvMogStVFGngZG3rIWPP28GJn45gIIFB0AVXbRTNYpQZDNKKe@vger.kernel.org
X-Gm-Message-State: AB4q+uFhN5xSQZ+PhJN/nu4RRylPhiGkF6r48QTJ4uEui8VJ+kWvJZJ+
	uCOcN/vUUKCfSBtWVbVPWP1QUyl9lqTHB7eb2B5f/KQcml99WE7BzSexvS6mLwsfdT0RwjQbHhW
	Ouw7ultLSs13frhiVk9LRmNClM3m/THfRQnEhY5DVXDoFm1PhwwK+6J/AUHSPSDcGUQ109rZnL3
	JiRhs=
X-Gm-Gg: AZFdTZd4+1bjWpZLZxqdJBIBTdY67Bl1ZphyvpDCDaIRAARqGBgv29F/ZJrAjspobda
	OOLgdQqIpZe5OzVpEnACIP61o0KS/ek8H04dy5w96Hks0WyuiWNhWDQZXYXf3jcXx/7jeCvkVeY
	ZFL72S6gMgZoOYEJ1XP+Z5y3CJEIwmqN6HoMHIunIQHZ633fzoRepz6jsLP7Y4ikbGZB4AM3N9O
	HwKWpgG+/s8Fi0t29BSWydHVLWhUoADtv7EfOy/IvhS992Vy1ghpy52wPFCiXX4sl7MYJlGiNOh
	53eWusranClGjR97baVGKRrK92Qy04i52QmeJN0Z+JCKN2w4b8l0PCJCDqij7WyahtFOZ5rfSFg
	crnd377oJFkDAuCFKvemsKXrwNAOH5AvUNmT8MskcZvgBFzuRsvvt73P2wxpQxhJkZcvWGIXNbg
	CpXDl8rDxoLuDPDkIgfInB
X-Received: by 2002:a05:7300:430b:b0:386:b7d0:adb3 with SMTP id 5a478bee46e88-387521e1bcemr9373018eec.30.1796530962686;
        Sat, 05 Dec 2026 20:22:42 -0800 (PST)
X-Received: by 2002:a05:7300:430b:b0:386:b7d0:adb3 with SMTP id 5a478bee46e88-387521e1bcemr9372985eec.30.1796530962161;
        Sat, 05 Dec 2026 20:22:42 -0800 (PST)
Received: from hu-petche-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bc9fsm24545576eec.6.2026.12.05.20.22.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 20:22:41 -0800 (PST)
Date: Sat, 5 Dec 2026 20:22:39 -0800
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
Message-ID: <axTjD5Ha5j81qjRx@hu-petche-lv.qualcomm.com>
References: <20261110092157.2989350-1-peter.chen@oss.qualcomm.com>
 <avUMs981FKk7Kr3a@vbox>
 <avV0Y5dLG0HOD1ny@hu-petche-lv.qualcomm.com>
 <awT8VH-ZccQXmw-G@vbox>
 <awZoaJ6Wlfuxvuit@hu-petche-lv.qualcomm.com>
 <axDSf7Fdaht9Qd9D@vbox>
 <axFVN1Hexh9T9WmH@hu-petche-lv.qualcomm.com>
 <axIqBQ5A2xrEd4XD@vbox>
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
In-Reply-To: <axIqBQ5A2xrEd4XD@vbox>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAxNSBTYWx0ZWRfX+CgYxS7T9bTy
 kw7CkDxi4So66QVyEPo4J1DEXhjDYZxL0iB9GA7xIBhWXK0Pu1dgF46lM096MILIqLHcnfY/ac/
 NC8c3bvVC3y/IOQq78eTs7S/0TLzHfT/sGMq/JRF+Iw2o9NLBAZDwFXY5hVq/R88Vsb1pPG3kwa
 yCB1M2jSGot+PryKTZeNy1lDTspOzMVgOJXkI8D02UHuOj3qfeCGwkVv/w5HgiQp21uHJe3F+8F
 kEwd8krgVE2aioP+ujntuYibVw0n+JdEv2mCKUyC7+qyDk3eUtaw2jwTfTaIc0+59hljuOBIMca
 lXo0nSWOKvRWRyWPl1vipgi9FTla8QmbxkKRqb+U/vjj93rN85KOtCz/T5w5mK2eWIZ+q7RLGE1
 gLiluaa0UP7wKfIYC1jvqAudYsQUtpdIOWkjRlGjF2PNCI9Ddo7igW0YFgnfbft2bDaYT3k5Pb4
 HNU4UWnYhH8ZuIxTvoA==
X-Proofpoint-GUID: M0vZpL8LQKh8fba1KDdeojz189SF3nuu
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAxNSBTYWx0ZWRfX1SpYmU3LCkLJ
 qPIneP0HY6FYTaUW26AgL5C6YNifsDzJvy9YeSklHmc8CaelQKP7+jrJ2mjO5BOl+j2y9xSKQWM
 Ri77DWHVmeMhaQb7Gb3jiA+yLkbIt+g=
X-Authority-Analysis: v=2.4 cv=c4U+0h9l c=1 sm=1 tr=0 ts=6b14e313 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=OCQ_-0m32_B1aKyM6iYA:9 a=CjuIK1q_8ugA:10 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: M0vZpL8LQKh8fba1KDdeojz189SF3nuu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 suspectscore=0 impostorscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060015

On 26-12-04 03:12:35, Thinh Nguyen wrote:
> > 
> > If both wakeup capability and wakeup option are decided by glue layer,
> > there is no reason dwc->sys_wakeup existed for dwc3 core, and there is
> > no glue layer user for that. But there are behaviour changes, I am not
> > sure if there is a regression.
> 
> We should keep sys_wakeup. It tracks the platform default setting at
> probe, which the gadget start/stop needs. The pm_prepare() change only
> affects xhci in host mode.
> 

First, whether the USB is as system wakeup source may be decided
by user at runtime, assume there is a system option at user menu
for wakeup setting, the user could change it at any time, the
default setting is not the final setting, do we align this?

If the sys_wakeup tracks default wakeup setting:

- At device mode, if the default wakeup option is off, the wakeup option 
can't control it at gadget start/stop, the wakeup option will be totally
decided by user option (/sys/../power/wakeup), could you accept this?

- At host mode, the user decides runtime wakeup setting and we don't need
to block any wakeup setting at code, and xhci follows dwc3 core's setting
at pm_prepare(), the sys_wakeup isn't needed, do you agree?

> > 
> > - At host mode: anything the user writes to xhci's own power/wakeup is
> > overwritten at every prepare. Before, it could be set independently of the parent.
> 
> That's intended. The controller's power/wakeup is the one that we should
> check. The xhci platform device is recreated on role switch, so the
> value written to it doesn't persist anyway.

Agree, although there could be pre_suspend script do that too.

> > 
> > - At device mode, current wakeup option depends on whether gadget start/stop
> > or without binding gadget driver. If delete dwc->sys_wakeup, it
> > totally depends on glue layer. For commit f9aa41130ac6 ("usb: dwc3: Properly set
> > system wakeup"), it describes a bug of enabling wakeup when gadget driver
> > is not bound, it seems some other places enable wakeup option, and read dwc3 wakeup
> > option, do some settings later. So, I am afraid there may be regression
> > for platforms which set wakeup option default on and rely on dwc3 gadget driver
> > disable it.
> 
> It's not affected if we keep sys_wakeup. For qcom, device_init_wakeup()
> should be moved before dwc3_core_probe() so sys_wakeup matches the
> glue's setting.
> 

Yes, if wakeup option is default on, the device mode driver sets
wakeup option at gadget start/stop and without bound gadget driver
situations correctly.

-- 

Thanks,
Peter Chen
