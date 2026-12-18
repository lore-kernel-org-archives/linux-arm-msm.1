Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797637515;
	b=SVpQV8Qt0fc4rCTYCpsss2mXEvV/ziHCXlcrHS5ykfXC58eckL2jutRcTpKsputDS9vD
	 fYtPqCaMSM6R4KiMNgP07jk3oqgLDdQEIuXEquEaiqfNo5IrEgD4UxpxzV6mLvDqUAgr1
	 TgmlAEsGv9E4PEp1XX4NWmiMmnUuSgFj0hw4j3i5CtZePSxKRQRUR8TSoEnMR347Vn4E7
	 yQjlvKWYTaFkkAUY7pffEutd2EcM5WaYFi30KnuCRekZqqNPrUgrpaTIRAJhMBdDyF7U2
	 6ddMH8dPE6IXoA5dZnuCwyZrkQRBWgChZgOO8jAL1F6X+cY+tak3FnZ78J5vTybuNoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797637515;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Dw04RDGHghD68UWpwKM1ACrx+S9Fj3WiIh1ggxHfFJw=;
	b=hcbGwsVW74McdGT9vw/3nCaqLVyqGwVxx4ZRwFoBHHzRbtBU2BmFPaXlT3dGMy9FeYkj
	 jX/0jj1swEQocHGnCTe08g93lfOlLZN2FOcTUm8Ea2IPY5iUdjg/n2SPjB/dGsRnhyE+a
	 ymoTLJmXj3uWkV8pHpbgBws8cLf+tUNrEXnoUbPL/p+ByQAtckn+eO3O8aXBjQgcOtu/U
	 zcQWHReIz5fUl2ZLa0qgDRZf35+0yqVe4OjIB7Pxl3/M3TiUQjEMKMvxUtA3kaKWNV3M5
	 h3P+cG04hSpRepkwgm8BK64Jc+PO5Wyw+riNiZpbUYZJEWXaNjTBcUTQE/WaFJ/DS3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NTgjuT3H;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TY8Ct4sD;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79B1E606A332
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 23:45:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79B1E606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NTgjuT3H;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TY8Ct4sD
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINQm2F862785
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 23:45:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Dw04RDGHghD68UWpwKM1ACrx
	+S9Fj3WiIh1ggxHfFJw=; b=NTgjuT3Hyywh0aRAhFVcREHcsYFQ66/HjnfScd/H
	H4GLHib8KQEMJsM8drMS+ZNpHrzJSbhYUtUggjYTcwXwO82+tL85DrTGaiPh0nf6
	pr9qLTCmzha6ItGWnzxcBWWngByh4kxno/hopMckifBgFKk5xWSJt7eRxPZmRQGk
	ZCSOlO/4s9d9jN7Y++72Pk2kD/46+F3ZKmxxTB9neLJ5CrfUEqaJzx95Ym2Yld7P
	GYoWOjsN+xcmh6plnR+jPgwQy1+sJfo4YOndacLogmLxSUxU2mZKyhY9IQg+wDZc
	TtywtxNBc/aNB63tZ0qnkvWckuIN6A+iW9DCNZE97IlZ0g==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfbbvdq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 23:45:13 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33713e5e6daso3124107eec.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 15:45:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797637512; x=1798242312; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Dw04RDGHghD68UWpwKM1ACrx+S9Fj3WiIh1ggxHfFJw=;
        b=TY8Ct4sDUJg5V5lubff9QILWY0R1qQwAfxP/nvL9qkawPQ0QiERPgJ8nNcIHt6daEg
         ParZTFtPV0fI9qxZvw+ZEgbILZ/oH6qy28s2svJm19nYaFL5zFk8lJvAeV+cAjkAaSTv
         XWMZQRfe/7THhQNK2/JXdTc3CFGa03SO7AVn8nUVb7LS/O5m4omAQs0yBHKRuMwIJMMZ
         x7ukx6cecmwswgOUMLCvMLFPd4A6Cj9TCcB6UmAcQB2hOB8pjgsGyl3v/mTyBc6kuGij
         1oeepXYCJiRoSGjUY4XfAZgpHT4OmaTODrTDMN1AvpeqoAsxSDByzj3cz1/XXhI2SJlU
         dA7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797637512; x=1798242312;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dw04RDGHghD68UWpwKM1ACrx+S9Fj3WiIh1ggxHfFJw=;
        b=duculBilZv4GDpLxt2drMurhoC5pZkQbLxiDwEHAFCy+s7QQ2REkhZ1+yGbHwTj9Py
         6iJm4Z3ZihbuVn8qpGlf/h+NOiiWO4q4Uo7KUjTRqxbLH3/+N7I0bqqUXBZ+7AKUBxdB
         D6ljNwORf/oam4tspT/zppEH1fxt5YEHEsQFcA6PD/CDFQ95iYzKWYB4fu2iOCKC7P3z
         Ws5aCMec3oW794J/5Zn69RgChCAjdyxj4G3m2fgd+oI9rNJlVUA+DEG1eVVg61D5D+SP
         P73cZXHdzaXNkiQ2nOlO/jxQvmfRiEovm2UowlpB58E2K7kVi8Nn1AmzU6ZWM6Zr0sZ+
         CIlg==
X-Forwarded-Encrypted: i=1; AL+hErHW4thEmPjUHF1KvcYJu9+2cWQYPvS2IBTzglyvwYdUeZ05KzdraPH7kVETryQL0pvFWvIOvgfqSqfWZ215@vger.kernel.org
X-Gm-Message-State: AB4q+uHn1JGNbcFuh4nVIBGfk+9VwyaWkpzUlBPWU+47ZubQERgvcaBl
	AEyjMQQUy/pa2+/PzHbp6XZVvIDE+dQe/cTQFRWn6JdkJ1Vk4470IuiVVzjBzFwD94oHB9y5cwh
	EMa5XkxDkoasfQaedB+MlLH9/w6Odh6+aKgrraT30jZ3Ba8XzGAYcNPPFBfqsruI9N+fR
X-Gm-Gg: AZFdTZfygq6gHEFFvc/x+6THlgRKMrUKHc9bV1uXNHK7aK1+qWmIRIXCPQPAekgb7Ct
	39yoQUU3hIprzY+UAil9H+oUsjLpK+57wsDYGd/NsCLU++ycGkr7MZDeymgLLMUx+7FY/tOtnIX
	XEnYrfbSah3IsK96I13JcAO9TNQM4JqZOIl2qvniQNp7APoEPKzjynDxT/PIOngFGtqKtoQ1fqB
	QAhtO6ztSI40IsBY0Q0RSP+IGZTHxxiuTYsH16rmoGj+14qCvT0F7zu1juJmBqtmOEVhIWF4nYx
	5ZtnoLihonIzENqplUkMY9TKfmz8qSQ8tfbzb2J4VLgwUkjsqE9YYHGBMXgvgdXgvjUb7r3c1Yb
	ZsaFRVc6FNYI2Vkujzq8Cup8+OXkBB3+xuNLpAxgrlvHfcQWpJBTURiB0N3eK7Q7Qsix+Rv0VKw
	8NoK7uPms057wyb2yd2hgJrCwByA==
X-Received: by 2002:a05:7300:cb85:b0:375:7be3:1bbd with SMTP id 5a478bee46e88-38a9a3af162mr137557eec.23.1797637511955;
        Fri, 18 Dec 2026 15:45:11 -0800 (PST)
X-Received: by 2002:a05:7300:cb85:b0:375:7be3:1bbd with SMTP id 5a478bee46e88-38a9a3af162mr137530eec.23.1797637511371;
        Fri, 18 Dec 2026 15:45:11 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a337c55sm250430eec.10.2026.12.18.15.45.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:45:11 -0800 (PST)
Date: Sat, 19 Dec 2026 07:45:05 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-pci@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] PCI: qcom: Mask PARF_INT_ALL_3 events on Nord
Message-ID: <ayXFgQ0uMEITi8C8@QCOM-aGQu4IUr3Y>
References: <20261210082249.828845-1-shengchao.guo@oss.qualcomm.com>
 <20261218190646.GA3027310@bhelgaas>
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
In-Reply-To: <20261218190646.GA3027310@bhelgaas>
X-Proofpoint-GUID: LBrs1RuVpvWk6sn3WhwU8tNj-M1XZU3K
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5NCBTYWx0ZWRfXy9P8XYnBydjP
 kReo1U+zdDZ/pQyG9lXAm8MxGTs214DGctI/fvuIBdHYwmvPnM3DJQKI+mHdccUWA+xf3HXxKJ1
 2r9VoUb8tIM3E66rrahyl3dOMPPwh+o=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5NCBTYWx0ZWRfX1IeX0L1YBi80
 X0rdCPYGo9IL1OBuO88//Zxdgx/kfTH/8ZIudfaXlj5BBT2lmlDyKnDtNebAHyTTtrUWrjreWnO
 HPwqvOj3Pofc8yfiq+j4p3VwhmSGICjL+B5sqzokfnV1rbJdNH6iJZFGs7X+gdqmbCRo1rxB3Nw
 lnybJR+MgG76VoXxBa+7GR+3SOuDpVbWysuQLTdgAvZ+K9uIJ0FiNX9j7Fkuzrbx3IxnHMZ830Z
 vOKrvdR6IMY5Hmh4/4IJ6AZSVftwrUhEiYilCn4pyYXut7KuBpCW3KV9i4sN0JjysExZoFZ9kBY
 kB/caLgx0ZBZZT0j+SCuKMuGJ83ClnsTtQ7T1bntHCfUXPy/Bd2jEq5RRfpd+ikawcneWr3d/SN
 de5hGiPkv5nGlv/PajPAwWckzlIiNEUC4i4RQGlYkcw0wrmAxf/IQYOogHepE/uFFeFdY8IzaXG
 A6aVQiiO1GchzBiO3Pw==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b25c589 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=ji4-GX6csshvNUGukUAA:9 a=CjuIK1q_8ugA:10 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: LBrs1RuVpvWk6sn3WhwU8tNj-M1XZU3K
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180094

On Fri, Dec 18, 2026 at 01:06:46PM -0600, Bjorn Helgaas wrote:
> On Thu, Dec 10, 2026 at 04:22:49PM +0800, Shawn Guo wrote:
> > On Nord, the PARF_INT_ALL_3 interrupt group is unmasked out of reset
> > (PARF_INT_ALL_3_MASK reads 0x43fff), and its events are routed to the
> > same 'global' IRQ as PARF_INT_ALL. The driver neither handles nor clears
> > any of them, and the global IRQ handler only looks at
> > PARF_INT_ALL_STATUS.
> > 
> > Some endpoints send a Device Readiness Status (DRS) message after link
> > up, e.g. the SK hynix HFS001TFM9X186N NVMe drive (1c5c:1069). This
> > latches DRS_MSG_RECEIVED (bit 12) in PARF_INT_ALL_3_STATUS and keeps
> > the level triggered global IRQ asserted. The threaded handler then runs
> > in a tight loop with PARF_INT_ALL_STATUS reading 0, starving other work
> > and stalling the boot (RCU/SRCU stall warnings).
> > 
> > Mask all PARF_INT_ALL_3 events and clear any latched status on Nord in
> > qcom_pcie_host_init(), after ops->post_init() and before PERST# is
> > deasserted, so the mask is in place before the endpoint can send DRS.
> > PARF_INT_ALL_3_MASK is reset along with the controller core, so doing
> > it in qcom_pcie_host_init() covers every path that resets the core:
> > probe (before the global IRQ is requested), qcom_pcie_reset_root_port(),
> > and system resume through dw_pcie_resume_noirq().
> > 
> > Fixes: f75d2d64fff1 ("PCI: qcom: Add Nord PCIe controller support")
> 
> Since f75d2d64fff1 is still queued and hasn't been merged upstream
> yet, would you object to squashing this fix into that commit,

Not at all. Feel free to squash, Bjorn!

> so
> there's no bisection hole, nobody will trip over this tight loop, and
> it's one less thing to backport?

Sure, it makes sense!

Shawn
