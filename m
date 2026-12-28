Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798465887;
	b=KpUuEmptv+lpb0CAei/+BV8oms2m9MYv40M0PyRlK/SboaKVsaRzI/SVPQIZiNcF4Mh5
	 t14JHce3e2mK1oO16tCMST2RsWjLBeHUCG6MxpwIUNuNC/VtmflVNaxYlYlcAyh3tSKnK
	 fDzSJ5FisUiL/BJHjEybHkoefo8HtKgMmQNZMg4BhzVI/odadr0hjZC0PxADPiS7Gr4UG
	 9z0pccVcmpm1DJuc3cjjtoGafquFzNe3zzVmRK8QutbY+ec8HrzQEwtl6DRFqS9+4RGuu
	 wBxDq09nFHlDFhOp0awFAW8y+2y5wmkRZXXQOV6IZi+perNdIK9Dl5wsmlxUpG4eE5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798465887;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hazVv+XSYOjyq+Tp+s8mEDXvBaVED6WsXU3YrNWtubg=;
	b=4/5TPweK20IA0RQ4kLTbxGLlcuQdRcqHUkS4oQ4uXwz0rVH8qGbysz22iCKrkJUdErsi
	 +NdOjBsXiT6CP2uSQJuXyqrb50b+XCNHGSVjlAbJsqYiEdZTkClTvATh7hFBV7UjtH2xk
	 CLZVtu3kHPggCGuoQoPITuPxhrHFoTpt8ipUApSUkNXbO4O9xU25FcqocJG3tTqqWQC0k
	 6H1SMVnNhcjK0AvppqswR/vJMAKWIFZLlZ3oSVrYJkTYnKOJs1MteLEOZ2iqtyCUo5jc9
	 FzP7u24TpqHfRvFbMiU60ie0mpgNR0Fi03UpKSzIeUGDcsU3zqSO6Piy8BK0mRbdpBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P5xa1eOt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JC8ca82b;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C263606A683
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 13:51:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C263606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P5xa1eOt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JC8ca82b
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSBpQQf1100917
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 13:51:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=hazVv+XSYOjyq+Tp+s8mEDXvBaVED6WsXU3
	YrNWtubg=; b=P5xa1eOtwmrJl79+0W2kbFGstkA8Bbn5DwQPN/eYKabiL0n5auf
	bXI8V8fm41XW8L15/oHsXpg2db4lZ0NQO2714tu4PEdJiD4+71yGh3ftKsTSRcPM
	zqX4tgmZL66bsQK3iA0bgxjc1gsEWIvHAA+d7yLQoHeNaLu8X7es2KCDcahV7mcQ
	urHYymf/SHnkxZeaEaK0ZW/Stp1Y27JI6t2WU4A9+LLk3Pebm6PVmXVsf4ZCpBms
	VlLqsFVzfF5HoX0tcz2thBjgVhEb6ZbDyc9nP5xm2cP2hbyS/GX2e/zmmPdHNWQ3
	IztxqtgjlVF/qTgnbgkGU8UNDhQRGnbIXWg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6rjw8vc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 13:51:25 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bbd16f349aso4600538a91.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 05:51:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798465885; x=1799070685; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hazVv+XSYOjyq+Tp+s8mEDXvBaVED6WsXU3YrNWtubg=;
        b=JC8ca82bqyjEwPA/kTz0mkvv1xq4Pz0JIihFVFZ/1t1x2DaZKy2mWlNpAbaj3kJJ2+
         j9yu99XpEaw/AaF71iyS2ESXbQzBU9hOfWBYyxhuLYjQ3ol/XFsTqX8P7OPTo0Px1oBR
         G/l+1Q3J3ZSvi0C5rDQpfLyuPIh3tKxr5GRDoAn1daPTPel9kjEwO778WINcQIz7cZdw
         NzsUbBDHq8orNj/27Xrlmn66yj5fzYbrIePjctxfUylcCL3aTi2ix91f6tX4rWovwBa1
         cfsW3HcWBbNO9ZooLOyYkKF02GXR5pEJP8ZYov/WVPNlqEL+gx6wEjmXcbiCuOV46uHp
         MDVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798465885; x=1799070685;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hazVv+XSYOjyq+Tp+s8mEDXvBaVED6WsXU3YrNWtubg=;
        b=RFjjmHor8mgz1+ak9C2sG/sctSshbZG2qrXiwjhU5xpAyzt5TVTz5Mg4hHekdFnMlJ
         +2Ob3HMXOvWDHkSMDK8xL854EpLtJQliMlRHdqNjgo3BtG0G01lGcZucAcrXFyfgMX+D
         eOPGzp6fUNjZlbjBT8cX2AzEDDk0cofIJTXWrzwEYVZ1Q8ihDHRgFWljJEvuvH54y35p
         mctZR0VwbNQE1g5IQlsG2sc+CKto94pQASFl6g6pFTeOQ0CffUjvDi73jul+UdLARrDH
         bM7+oHIe4qgpmejQszK3CrMfFow2PUY8l0rPlX1qQfpEhsfra+93phO83rnPQOG8GhFl
         cq3w==
X-Forwarded-Encrypted: i=1; AL+hErGauac8pJP9nHXZFFYtJF953NpmzMtPToqfZgVAZg9AWPJ1yeNSGvO4XRbLDcN/GB/JanxDKEfpfnivEiFY@vger.kernel.org
X-Gm-Message-State: AB4q+uEJH8GcrhzmKKuq0/oZcFnqTiiKXQzjHu3UZx8C6Q5LqjlUTJag
	2/YJGprnlVz/Wz6/IkR+z3Q3h5MGsy2mDwCIldyud2DxlJ5dJAIIQE+e5DEhXQ38bBvdUu21iHh
	neNEiWk8LdCrlWGh+us4BaKi5u06nvddsF3D90vkWKC+9nBu7wfesuRLk+sYfvyKOnzCG
X-Gm-Gg: AZFdTZeOc5XnYVO0d8AefG0WvnPDAcEAstEaxsK6uRLNwV3gamubrD8BdrRMfrA9gnj
	LvJXzWDGq8t++euPZetk1t1IB002eo7n3oEJo6vwg1U1U2huLwh92R31v4Vvbmu7VkRU393WhOr
	GCwrholnPEf1MYf2TWSUQoE0gt3UpInuvqJp1Rrc36Zsyl9MNqYdpTDajxOCAwfeOsmEHV2uTzl
	7KnyGmMPRER5ArS3m6Uxdxipoz2ftWXbodj6BAj/FqJ1zIqjZw/2KIXLLAPqOu899L3PyyAVJfX
	Sfz44Mn0RgvDqlDWMzi+iBQcUB2b5h7hFlPA8G6SJvd+25F/PHPQ/1URKOpyTYwF37b9qApt0So
	Vl5l0rhNwC9ZQRhbe4nwinY9AoG3biJmDyEJ82sp72SgN+4cPIMi7Tyv/iSxBrUorbb1HZtH3C0
	AvyDWA0zp3lOD6ta4=
X-Received: by 2002:a17:90b:3d8a:b0:3bc:2e3c:b7e3 with SMTP id 98e67ed59e1d1-3bc2e3cb8a3mr7823552a91.56.1798465884661;
        Mon, 28 Dec 2026 05:51:24 -0800 (PST)
X-Received: by 2002:a17:90b:3d8a:b0:3bc:2e3c:b7e3 with SMTP id 98e67ed59e1d1-3bc2e3cb8a3mr7823537a91.56.1798465884057;
        Mon, 28 Dec 2026 05:51:24 -0800 (PST)
Received: from hu-faisalh-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc919094a3sm5919130a91.2.2026.12.28.05.51.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:51:23 -0800 (PST)
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
To: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        krishna.kurapati@oss.qualcomm.com, peter.chen@oss.qualcomm.com,
        krzysztof.kozlowski@oss.qualcomm.com, robh@kernel.org,
        conor+dt@kernel.org, krzk+dt@kernel.org, p.zabel@pengutronix.de,
        wesley.cheng@oss.qualcomm.com
Subject: [PATCH v7 0/6] usb: dwc3: qcom: Add firmware-managed resource support for SA8255P
Date: Mon, 28 Dec 2026 19:21:09 +0530
Message-Id: <20261228135115.2721732-1-faisal.hassan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA1NCBTYWx0ZWRfX/L40dlxO5BPi
 f7EosChrum1qUyPoeg0Kgi/Un6dP2J4eqnEqgKXvxJP3F9R+Tk4UZCMVkMPpfziL1eDe76VAnX4
 q5SfsxsUMcpH1ZUk6tYvpC+G4lCgIQ4=
X-Proofpoint-ORIG-GUID: 1V_oBirFdUGKsqT_tD2xtWT_UghLrwMw
X-Proofpoint-GUID: 1V_oBirFdUGKsqT_tD2xtWT_UghLrwMw
X-Authority-Analysis: v=2.4 cv=DYGCOftW c=1 sm=1 tr=0 ts=6b32695d cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=n-2pME39lp7go1itdekA:9
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA1NCBTYWx0ZWRfX/14E6VTtGZnp
 01n2JvTK3jNYM2FV2uZklDtf5ZxrJGhmE8cGD/l0U2TCZdWnsJBCJkINktRh62Ewn4HaPgsm27B
 C8XaQpdxct2loneYb1T3i1aGhablQ+6eSG6tcTKjTuP9R/0fqoTajR/+ec26epUe9MQ2aQxYjrx
 CIyPUzGbEBh8VFE3EHTIL0YOjvzVzTvbNfea+eLteVMJ1sv5WwHHSfyRNpey2ChkmvA+xZ+XvHn
 5B4wgr/5EnQwBeneaK1Jmcste1s1cG20jvT0B3YiDKbPKVPlHoeVAFVrMY413LTMJwMcPnohioe
 u1V0ZXpNK2PsIF9Y/kA+5bFeJwlB0b56yft+p7jeHdEiwuQJ+nPWwfsyWux1NHdT4/9aNIwWX8Z
 aJcZeBTJb8Al6fjJf+K+zoWoddrVG/E1/SdtbJzttFTjbP4ulNMgA0/xS8CMI8qaL2zuoYNF6DV
 VkMr11TK3zW+Dacw/lA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 clxscore=1015 malwarescore=0 priorityscore=1501
 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280054

On Qualcomm automotive SoCs such as SA8255P, the USB controller runs in
a Linux VM while the resources it depends on (clocks, interconnects,
resets, regulators and the GDSC) are owned and sequenced by firmware in
another VM:

    +----------------+          SCMI          +------------------+
    |    Linux VM    |  <------------------>  |    Firmware VM   |
    |                |                        |                  |
    | dwc3-qcom.c    |                        | clocks           |
    |  "power" PD    |----------------------->| interconnects    |
    |  "bus"   PD    |----------------------->| resets           |
    |                |                        | regulators/GDSC  |
    +----------------+                        +------------------+

Linux can only vote two SCMI power domains:

  - "power": the GDSC supplying the controller
  - "bus":   clocks and interconnects used for data transfer. Register
             accesses through the controller also need "power" on.

Votes are enabled power first, then bus, and disabled in reverse order.
Runtime suspend/resume vote only "bus" and keep "power"; system
suspend/resume vote both.

The automotive platform also powers the controller down and enters VDDmin
during system suspend, with or without wakeup enabled, so all controller
state, including Qscratch, is lost. This series adds the domain voting
and the recovery that system resume then needs:

  - reset the controller and let dwc3 core reinitialize it
    (needs_full_reinit),
  - reset the xHC, which dwc3 requests from xhci-plat whenever it powers
    the core off for system suspend, and
  - restore the VBUS override when the controller is not in host mode.

"power" stays on in runtime suspend as the controller can be accessed
while runtime suspended. The domains are attached with
PD_FLAG_NO_DEV_LINK since runtime and system suspend need different
supplier states, which a device link cannot express.

Based on usb-testing (190437dbf86e). It needs Filippo Falezza's "usb:
dwc3: qcom: Restore UTMI PIPE clock on resume" [2], which has to run
after the controller reset added in patch 3, as the reset returns
Qscratch to its defaults.

Testing: SA8255P Ride, usb_0 (a600000) in peripheral mode, usb_1
(a800000) in host mode. System suspend used pm_test=platform, so the SoC
kept power and the firmware-managed domains were cycled through SCMI as
usual. Over 10 suspend cycles both roots reported "root hub lost power or
was reset" and the attached devices re-enumerated, adb on usb_0 stayed
functional, and there were no xHC errors, SMMU faults or SCMI failures.
10 unbind/bind cycles of each controller ran without lockdep, BUG or
WARNING reports. These runs were on the v6 base (linux-next 7483ffa9c2c3).

The rebased series was also run on usb-testing, with the SA8255P PHY
support from linux-next added on top: 7 suspend cycles with both roots
reporting "root hub lost power or was reset", no xHC errors, SMMU faults,
lockdep, BUG or WARNING reports, and 10 unbind/bind cycles of each
controller. A further run on usb_0 in peripheral mode with an NCM
gadget did 10 system suspend cycles; after each the UDC was configured
and the host re-enumerated the gadget. These runs predate the last
changes to .prepare and the suspend wakeup handling in patch 3.

Not tested: recovery after a real power loss (VDDmin), wakeup from system
suspend (not enabled on the firmware-managed setup yet), and the failed
resume and failed remove paths.

Known limitation: if the glue resume fails during system resume, the PM
core still resumes the dwc3 and xhci children against a controller whose
votes were dropped. Mainline has the same behaviour, as the glue returns
early from system resume on error. It is not addressed here.

Changes in v7:
  - Rebased onto usb-testing. Patch 1: use the per-port interrupt
    helpers. Patch 3: set needs_full_reinit from
    dwc3_qcom_fixup_properties(). Patch 4: no functional change from the
    rebase.
  - Dropped "usb: dwc3: qcom: Assert controller reset on remove and
    probe failure". On SA8255P the firmware resets the controller when its
    power domain is cycled, and asserting the reset line on the way out
    leaves the GDSC unable to power on again.
  - Patch 1: disarm the wakeup interrupts before the controller is reset
    on resume, so the wakeup line cannot fire while resume is failing.
  - Patch 2: describe the high-speed only controller (usb_2) as well: five
    interrupts and one PHY, selected by phy-names not containing usb3-phy,
    which requires qcom,select-utmi-as-pipe-clk. resets is optional. The
    example register range includes QSCRATCH. Reviewed-by dropped.
  - Patch 3: record the lost state in state_lost and recover on the next
    resume of either kind if a system resume failed. prepare() now
    runtime resumes the controller before system suspend powers it off.
  - Patch 4: restore the override only for USB_ROLE_DEVICE, not
    USB_ROLE_NONE, and not on host-only builds. The condition is a
    helper shared with patch 6; current_role is accessed with
    READ_ONCE()/WRITE_ONCE(). Reviewed-by dropped.
  - Patch 5: track the "power" and "bus" votes so they stay balanced,
    serialize suspend, resume and remove with a mutex, and use
    dev_err_probe() when attaching the domains. If the runtime resume at
    the start of remove fails, drop the votes still held and skip the
    teardown when the reset fails. Set pm_suspended before the domains
    are voted off, so a pending wakeup interrupt does not runtime resume
    the controller behind system suspend. The qcom,sa8255p-dwc3 match
    entry moved here from patch 3. Reviewed-by dropped.
  - Patch 6: apply only for dr_mode "peripheral" or when a usb-role-switch
    owns the role, so extcon-driven OTG setups are unchanged.
    Reviewed-bys dropped.
  - Link to v6: https://lore.kernel.org/all/20261209142152.3389756-1-faisal.hassan@oss.qualcomm.com/

Changes in v6:
  - Rebased on usb-testing. v5 patches 1 and 2 are already applied
    there, as are Krishna's skip-phy patch and Joonhoe Kim's "usb: dwc3:
    tell xHCI that it lost its state when the core is powered off", so
    none of them are part of this series any more.
  - Dropped "usb: host: xhci-plat: Support XHCI_RESET_ON_RESUME via
    device property" and "usb: dwc3: Support resetting the xHCI host on
    system resume". dwc3 now tells xhci-plat that power was lost
    whenever it powers the core off for system suspend, which is what
    needs_full_reinit causes here, so xhci_resume() resets the
    controller without the static quirk. The quirk also blocked runtime
    suspend while a device was attached, which is not needed as runtime
    suspend keeps power on this platform. [Peter]
  - Patch 3: no longer sets xhci_reset_on_resume; commit message
    updated accordingly.
  - Added Reviewed-by from Peter to patches 1, 4, 5, 6 and 7, and from
    Krishna to patches 1, 4 and 7. Patch 3 changed and carries no tags.
  - Link to v5: https://lore.kernel.org/all/20261123104727.1539149-1-faisal.hassan@oss.qualcomm.com/

Changes in v5:
  - Patch 1: moved to the start of the series; carries Acked-by from
    Thinh and Reviewed-by from Krishna.
  - Patch 2: new; disarm the wakeup interrupts in system suspend when
    the device is not wakeup capable. [Peter]
  - Patch 3: now follows patches 1 and 2. [Peter]
  - Patch 4: no change; added Reviewed-by from Krzysztof.
  - Patch 5: no change; added Reviewed-by from Peter.
  - Patches 6-8: the v4 broken-suspend patch is split into the dwc3
    xHCI-reset plumbing, the power-loss recovery (broken_suspend is
    renamed power_lost_in_suspend, and the PIPE_UTMI_CLK_SEL restore is
    dropped, see above) and the VBUS override restore. [Peter]
  - Patch 9: new. The controller reset on remove and probe failure was
    part of the firmware-managed patch and now applies to all
    platforms. [Peter]
  - Patch 10: attach the domains with devm_pm_domain_attach_list(), hide
    the firmware-managed handling behind the resource enable/disable
    helpers, return early from dwc3_qcom_interconnect_init(), and index
    the domains with an enum. [Peter]
  - Patch 11: program the VBUS override once, after the initial role
    has been determined, instead of from the role-specific branches.
    [Peter]
  - Link to v4: https://lore.kernel.org/all/cover.1793212717.git.faisal.hassan@oss.qualcomm.com/

Changes in v4:
  - Patch 3: addressed Krzysztof's review of the binding. [Krzysztof]
    - Fixed the interrupts to exactly six, with the names listed in the
      schema, instead of a variable count.
    - Fixed phys to two entries, named usb2-phy and usb3-phy, and made
      phys and phy-names required.
    - Dropped the redundant minItems from power-domains and the
      explicit "clocks/interconnects: false" properties.
    - Kept "bus" as the second power domain name. Unlike the "perf"
      domains used by other sa8255 bindings, which are SCMI performance
      protocol domains with OPP levels, it is a plain SCMI power domain
      that is only switched on and off. Noted this in the description.
  - Updated the patch 3 commit message to match the binding. Rebased on
    the latest usb-next; no other changes.
  - Link to v3: https://lore.kernel.org/all/20261010053246.2991984-1-faisal.hassan@oss.qualcomm.com/

Changes in v3:
  - Dropped the software node used to pass xhci-reset-on-resume from
    dwc3-qcom to the dwc3 core, together with its probe/remove
    handling. The flag is now a field in struct dwc3_properties
    (xhci_reset_on_resume), set through the glue driver's probe data
    and forwarded to xhci-plat by dwc3 host.c. This avoids the software
    node lifetime problems that led to the revert of the earlier
    approach. The old patch 5 is merged into the broken-suspend patch.
    [Thinh]
  - Renamed the flag to xhci_reset_on_resume and placed it with the
    other quirk bits in struct dwc3. [Thinh]
  - Depend on Krishna's skip-phy patch [1]; the property array in dwc3
    host.c now has 9 slots (8 properties plus the terminator) to cover
    all quirks that can be set together.
  - Patch 1: changed approach. Instead of re-enabling the wakeup
    interrupts when resume fails, track whether they are armed
    (wakeup_irqs_armed) so enable/disable are idempotent, and always
    disarm them on resume, not only for host mode with wakeup enabled.
    On a failed resume they stay disarmed, since a level-triggered
    wakeup line could otherwise keep firing.
  - Patch 2: dropped the wakeup value derived from the PM message in
    the resume path, as patch 1 now disarms the interrupts
    unconditionally.
  - Patch 3: interrupts were minItems 1/maxItems 6 and are now
    minItems 5 with the names listed in the schema; added dma-coherent;
    dropped the free-form descriptions of power-domains,
    power-domain-names and resets.
  - Patch 5: also set needs_full_reinit so dwc3 core re-initializes the
    controller on system resume even in host mode with wakeup enabled;
    restore Qscratch (PIPE_UTMI_CLK_SEL, VBUS_VALID) on every system
    resume rather than depending on wakeup, only forcing VBUS_VALID
    outside host mode, and never on runtime resume; skip
    dwc3_pm_prepare() so the resume callback always runs.
  - Patch 6: dwc3_qcom_domains_put() no longer returns an error: the
    runtime PM usage count is dropped even when put_sync() fails, so
    failures are only warned about and cannot unbalance the next vote.
    System suspend of a runtime-suspended device now also drops the
    "power" vote that runtime suspend keeps, so system resume stays
    balanced. Probe error paths now assert the reset again. The
    remove path is simplified accordingly.
  - Patch 7: new.
  - Link to v2: https://lore.kernel.org/all/20260903153827.3463313-1-faisal.hassan@oss.qualcomm.com/

Changes in v2:
  - Reworked the resource model from OPP-based performance-state
    voting to plain power-domain ON/OFF voting via "power" and "bus"
    domains, addressing Bjorn's objection that OPP levels conflate
    performance-state selection with power-state signaling. [Bjorn]
  - Documented the PD_FLAG_NO_DEV_LINK rationale (asymmetric runtime
    suspend vs system suspend supplier state) in the firmware-managed
    patch.
  - Validate the number of attached domains against what was
    requested instead of assuming attach always returns exactly two.
  - Fixed an unwind bug where a "bus" domain enable failure during
    probe would return without dropping the "power" domain vote.
  - Added the new qcom,sa8255p-dwc3.yaml binding.
  - Terminated the broken-suspend software node's property array and
    fixed a bug where the software-property walk in dwc3 core did not
    continue past the first match.
  - Fixed dwc3_qcom_resume()'s broken-suspend reset to only fire on
    system resume, not runtime resume.
  - Link to v1: https://lore.kernel.org/r/20251127-controller_scmi_upstream-v1-0-38bcca513c28@oss.qualcomm.com

[1] https://lore.kernel.org/all/20260914-xhci-skip-phy-init-v1-1-9c46b31a5a39@oss.qualcomm.com/
[2] https://lore.kernel.org/all/20261027-dwc3-utmi-resume-v1-1-ca9f0aa65783@gmail.com/

Faisal Hassan (6):
  usb: dwc3: qcom: Keep wakeup IRQ enable/disable balanced on failed
    resume
  dt-bindings: usb: Add qcom,sa8255p-dwc3 for firmware-managed resources
  usb: dwc3: qcom: Recover controller state after power loss in system
    suspend
  usb: dwc3: qcom: Restore VBUS override after system resume
  usb: dwc3: qcom: Support firmware-managed resource states for power
    management
  usb: dwc3: qcom: Enable VBUS override at probe for default peripheral
    role

 .../bindings/usb/qcom,sa8255p-dwc3.yaml       | 187 +++++++
 drivers/usb/dwc3/dwc3-qcom.c                  | 519 ++++++++++++++++--
 2 files changed, 652 insertions(+), 54 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/usb/qcom,sa8255p-dwc3.yaml


base-commit: 190437dbf86ed6ae20b8d57d45f9c559c49abfe9
-- 
2.34.1

