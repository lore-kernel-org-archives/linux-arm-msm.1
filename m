Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407397;
	b=imjj5vnWjohMGf9cfwq3JPr76/Bi3E295jhSZd4r1m1DZxUQqLwXDy3zYKRNRTCXqo3X
	 BxK4gZHC766+Kx+s3oo5Q4eVIcSRO/v7GwrJn9HIZYp0mP+Vr9WHXMNit4u8gGDT7UUf7
	 NMTgtvs+60NBegXhZQtKfHueDGQTUYxf5bLb8UcyFHbLWvjitd5cwI45jhoRKt+OXQNym
	 CFdlALsvhIf26WHIUiHf1QJG1jlL/We4yP85mrEls0ybqyj+ZpqyCEP4xORpOCuRmBLQv
	 UUraNrEFbbS2C5ioo33sLke8rbmngM267cuKRCxdbjaXRbRXOrZ+P7kNWVzCK0QIGTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407397;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Lp20ykpfIPc7G2iH6lN8ap2wOtB+f+fbRopM/z6th4U=;
	b=II7X8lGH22x9Og48O0i41j9p/Qf9zZEtZ3rnJO2yPrQb1IokANr+Q0BtMGEbV+rL5jFZ
	 NzoMCFXCIdWRiDBCH3fqJzyW6X7eTyqHTCKN1ncPD3rvpFO7vg1K3acTFeg3WH23jQM6/
	 Tg6mtRtLZcHZ2j6Dpf/UxQDtz98vRqpByn94dIACgsIMocMAlR58QHstplvozIpMVt5HU
	 3+21OLkuaOjoQQ1Fu/XjJkJJYP0XQOFBlx2Ysg4bmPhlxkRXSdU8z1qb83Sjrh+XBs+6l
	 1qoB/YN8un8iM2p6G8DdxJ166nLLgQanReGnbOwTY7SW4TT5sxU8l2czEHePbxeHf3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N1yjJhsL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S8tzIAG+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8565606A324
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 07:49:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8565606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N1yjJhsL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S8tzIAG+
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG5rWTJ106094
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 07:49:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Lp20ykpfIPc7G2iH6lN8ap2wOtB+f+fbRopM/z6th4U=; b=N1yjJhsLRr1oOenp
	F6rxBtiCnZ6z4tqI/82q2embbAi62ZD0SHVfojCEaO/xxF+4jdQVK3VxOVbu2Aqy
	7/Az9Rg0nylDjF8WCBAaZYExMOCbhCLPlq7JejCZt1uaQxZ7d8vDNCnBwaXJfHXi
	NsfZTnc+JMuZt5HkCAYsgmY3VypaRI9jh00AjldwEHSC+vXx0d4H0GGVlPDOyoP8
	MB07ftQz7UrnQVlcZiJIyuY3aUVkT0OhBDeBnR4gUbH5KLX445ypDOisP0S/C60x
	tsNBKAUtn0sGwuhjpsCyh0hqycTeZj5mQ6tarrhbzEOE9118JX+DfTnr1oNLtaUW
	JbKjHg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkmw1rerx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 07:49:55 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-383ec96a7deso2321812eec.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 23:49:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797407395; x=1798012195; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lp20ykpfIPc7G2iH6lN8ap2wOtB+f+fbRopM/z6th4U=;
        b=S8tzIAG+V6X08NUHjagXKgGkfvv9Nn3Bboc06ajcPCrhVRwrQg7ljLq3Y3f52FAfnq
         VzIAwYSerH4T4Xm0uuPaUBErl4V1UyFeXBJKqGNM5oHn2pCBl4SIX2f+ecDYa4F6vrwz
         qk6q88IgA+X9KxB6W2X8AVXa1X0RHDBIFsRlVuUk5CKHPi4aHasuO+H1EvpeODxio/DN
         6Ll235X4142wnwrNZn715YU0/HT4GHjBKlF8Pc51yoWVmLPWXfy4UePali8VXVQetsDm
         nrKKRcgIS8Bg9HK6yT36VIFUjQM0iNWpN6vRqiDKt9t87EZYp+1dJKv7v6xk7tcHVhXy
         vvaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407395; x=1798012195;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Lp20ykpfIPc7G2iH6lN8ap2wOtB+f+fbRopM/z6th4U=;
        b=TTXHd35DtmGlCSG9YWCudsbnFSNsMjvkhBd6T7DoQGgvN4Bld09aPon0EggMZ3ivB7
         5bvopnw9g04dlruc0UyFmeigl2/k3O+yiGaSYXWJO7UzJmh5lTQko4Hz/5Sdtfhi2kgv
         y2h9Chu33J+EYlcEA+xX/svRR+EXqyhIX0+srR5KiZR7KL7d7+5rqF+gmXXJmjVFJv0y
         /+Imlq1kYqHu7EtDZAR6Ws2rV/kjl4kRL93v1VappiM+cGJqcSLOUKH4ML5Yq+oO29IF
         vBZzXRWo9WbZ8ZmtMfkaR5L5Wjcjfx3citsefrKCcnUwukX6UehwCXnrIOg4HlZVlv5N
         JWnw==
X-Forwarded-Encrypted: i=1; AL+hErEG0M4FxFCVS8Mf6Coad292qKyCtvfImRNHeMIe3X/SGqgjDLWZgDSlTUpoCUsEfsxMdvp8CvKJ3bmFf8rP@vger.kernel.org
X-Gm-Message-State: AB4q+uFtIffhI/945ScObtOqLAfqLo2Toey3ylSmVS2n/QZCwJnpUOYI
	1pTA1f1vmRc6gzmLGy9HykjEDJLdp7hAw4+w/zm/r5YqfG+QPJ862hNWLSULsjQp5O0FLydCjY4
	hP+CYFMakgV4mZqzR6UO/DzpBvbkNNUNFHFIZStG6ejURT3ObXa/+otUfB0zzmVsZi2uA
X-Gm-Gg: AZFdTZdmpfQbc/ma3YKITFL6pErbvrP8X9gLG13dwPvr/rh+e0XAO7YzGR1vKRiuuCp
	KLI8QpL37uTYhYzXsL2RmOH0SHU+Mqj/9G12pdP3wJp0pHV0oRp7O7JKaYlHFZQ8MUKdIyS6WPa
	eevJ3l4SBCYzk3ucACaQ+GRVirs/X96Uk67Y5C8gCAFBx0QCm3DqQEBwLXdVxMfEczVyy8lfHiK
	gk6S/ghARjP/2705Z6A587IPS2GJMsohhy/HYP4Pb7WP8bV/4yCV97so1l6YEBpfApVGE5qZjSA
	EtzNo03RkUgzmpA3dDgVmWzowsgLDDbJwlGb0JfhGW5sH6T1zwI2U98ON+q0M2XJ6X0PpYvy7jb
	8c1zN0Jlv4HO82C1A7hHlgctnFU4IDUA5eEUQ3VzKAjlkF7nnLx2KEuWtGB3volO/rgB8Kd0FGr
	GHs8oS0nP7pSCY7jASV7RfbPYkDFTtjUYemN++l7Tn
X-Received: by 2002:a05:7300:730c:b0:386:c666:ec45 with SMTP id 5a478bee46e88-38a5439a104mr3039616eec.12.1797407394637;
        Tue, 15 Dec 2026 23:49:54 -0800 (PST)
X-Received: by 2002:a05:7300:730c:b0:386:c666:ec45 with SMTP id 5a478bee46e88-38a5439a104mr3039587eec.12.1797407394155;
        Tue, 15 Dec 2026 23:49:54 -0800 (PST)
Received: from YUANJIEY2.ap.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4d8e370csm8810703eec.24.2026.12.15.23.49.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:49:53 -0800 (PST)
Date: Wed, 16 Dec 2026 15:49:44 +0800
From: yuanjiey <yuanjie.yang@oss.qualcomm.com>
To: Doug Anderson <dianders@chromium.org>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
        robh@kernel.org, conor+dt@kernel.org,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        linux-arm-msm <linux-arm-msm@vger.kernel.org>,
        LKML <linux-kernel@vger.kernel.org>, tingwei.zhang@oss.qualcomm.com
Subject: Re: [PATCH 1/2] drm/panel-edp: Add Chrontel CH7513
Message-ID: <ayJCmFoVkbBCjas_@YUANJIEY2.ap.qualcomm.com>
References: <20261214-hamoa_come_edp-v1-0-a1e60279ce19@oss.qualcomm.com>
 <20261214-hamoa_come_edp-v1-1-a1e60279ce19@oss.qualcomm.com>
 <sashiko-outbox-267975@kernel.org>
 <CAD=FV=U3rhRMcOVwxNvCD+_3yUnjpvsyctx1idLTRgPitjDwBA@mail.gmail.com>
 <ayCmkRXcF4jux2Xw@YUANJIEY2.ap.qualcomm.com>
 <CAD=FV=VsGiGivASmrRVgy+8cPEZ3wHMEY1DG6rafjZQ7SVD6=w@mail.gmail.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAD=FV=VsGiGivASmrRVgy+8cPEZ3wHMEY1DG6rafjZQ7SVD6=w@mail.gmail.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfX34qgzsKyymly
 +j1W6rwavnQO82HZVK2aR6QKkLh9YA6yvCgI+8zMHf35ebsTNj1NCSbr7w3beT/h+G109COEBbo
 wz6Plg/xT1oi1U5QIaEKXQkBj/O1pSUXq4dLF5GvTRpZTz4wEKKHbd/Xecy6lMLlm1t2IWaxjey
 D2Eik1GzfhLcxjrp9UNh2O3DonlPh8P90cWjRoqXB5TbJVVHZXuh80cJEHruDpeEKJ+2H2hlDg4
 0pat99mhLMSfBxhA3uT9+QkscUsyugCMkyuhLJDHf+zExk9qwrOmolZkSfMIjh2CoLAqLpS9g+q
 8xitbaUI8Xo2oCA1yLCyjtl+HCC+XCa5OkW3Mb9mNAYXtsV/cp3PPMu2uN74nzA281la+fwZMI5
 oqAlMDZSLi4FtYT8qM4ta05mWkXOc3WGQWJP48hkyiOuOelQw/yI03mC6gvb5Ab4Ueh1w/kezbR
 wDJBlmtwVaZAe7kr9yQ==
X-Proofpoint-ORIG-GUID: 55Rl0rmX2T8fRyy2jesIMJE4zffW4ic3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfX8AudfCQ+TdF/
 MXOiVdQHgYnNTGZ0JqrAFi9HM3PPm/87Gb9Ogy/zCYMWiEdtlbfSO+GKuAOYwApvjMDJY12Eb3t
 7xVQQerA2iwIdDjlxiXDQUI+UCSFLvo=
X-Proofpoint-GUID: 55Rl0rmX2T8fRyy2jesIMJE4zffW4ic3
X-Authority-Analysis: v=2.4 cv=LpcHWXdc c=1 sm=1 tr=0 ts=6b2242a3 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=6eOedpvK2aa65GcqxXkA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160030

On Tue, Dec 15, 2026 at 08:48:55AM -0800, Doug Anderson wrote:
> Hi,
> 
> On Mon, Dec 14, 2026 at 6:31 PM yuanjiey <yuanjie.yang@oss.qualcomm.com> wrote:
> >
> > Sashiko is right, and I'll drop this patch in v2.
> >
> > I went back and checked the board schematics:
> >
> > On this SoM, panel VDD and backlight enable are driven by SoC GPIOs,
> > not by the CH7513, so the panel-edp delays directly sequence the
> > LVDS panel.
> >
> > The "CHR 0x408c" ID is not really tied to the chip. It is the EDID
> > from Chrontel's default Boot ROM image ("CH7513A000"), so it says
> > nothing about which panel is behind the bridge.
> >
> > So v2 will just be the DT patch, using the default conservative
> > timings.
> 
> FWIW, this might be OK for a short term solution, but it means you'll
> always be booting with a WARN_ON and with very conservative timings.
> It sounded as if Sashiko was suggesting that you actually model the
> bridge chip as a driver. I haven't looked at doing this, but maybe
> it's right?

Agree, I check the schematic agagin, here we can use PANEL_SEL pins on
CH7513 to select the panel type. Different panel should own a panel
type.

> BTW: I sorta have to believe that the bridge chip has some type of
> storage on it that holds the EDID. If it didn't have this, how could
> the display resolution / display size / refresh rate / etc be correct?
> If the EDID can be programmed, it seems like you could actually put a
> proper panel ID here? Of course, then it would come down to how those
> panel IDs are allocated...
Right, the CH7513A loads its configuration from an  Boot ROM.
Once the firmware is flashed, the ROM holds a table of panel types
(LVDS format, timings, power sequence and an EDID for each of them),
and one entry is selected by the PANEL_SEL[4:0] pins when the chip
comes out of reset.

On the Advantech SOM-6820 the CH7513A is not connected to any I2C bus
by default (the resistors on its I2C lines are not fitted), so the ROM
cannot be reprogrammed from the host. The only knob we have is the
PANEL_SEL pins, which are wired to SoC GPIOs, and that is what the
driver uses to select the panel type.

The EDIDs in the stock firmware also use the generic Chrontel vendor
ID rather than a real panel ID, so edp-panel cannot tell which panel is
actually connected. so I think should described panel explicitly behind the bridge.

Thanks,
Yuanjie


> -Doug
