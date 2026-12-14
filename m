Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797265463;
	b=WVWAxIA399Si5b0SqEA6VM5F9yFJqUGcYKbI8kWeqNnLQ+kTzXRaYeyvbYrzHb2K6u0r
	 EnTOhLicTiqSXjrCEIZudCkpoH480pSJJ5YBIafHYe1nfp0/jQ9RmqK/HjRXPpELa0+WW
	 6lOwXK2CUsK7Cz9mePgaJNpeOVS9zSq3ZrqIIP4yxLiQq1869HgGdsrCZQucXrzsxNKwj
	 49VpLv+WMTBnj1aGXOoyYvd0HFS1k+wYTUO+N+sgtcMQLFPUjif0orsVeCUy/AYN1Q++w
	 vCuGwWiB1NfPFvs0A6/QvDzXqcWgGcMb2NTBwd780+zDqjd6eUDVrBPwwVdfMHKCMow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To;
	bh=cxbZ1FoBIziW/pB75VJxWViVoPq5ysUzP2Qd+GzgB3A=;
	b=vJzZvO6cR/dun3bjqXVeFYACtrjITaZrovIQJbUvhv4qzV4bLOS7aZJcdXIksjGZGF3a
	 Bn57nIQXFQxFn9SyYBUHGDG7HM0yAlpkt5L9jLl/bi2JfTnA9KQu+05eLbZd3FL0860Tm
	 GyeKp9QTZY6gQBF01nivu9eFJYKcStrY4M2f0LS7mZjjRzE6j5KH5XfmrKRhUDXgjWzzQ
	 49320QoCiKLlupS2w3azDKH95OWSHz48aBFb9h/MTLuFXWKirx/xIoMHLyLHCRV3s9Du1
	 ok5lAlxmSUDq8AFG2yO/K2MKOUamxpctxYdX+3i7ukn2rY5XFJO2s3JcJ/lzuQJN6IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=4IGOH4gu;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9AAE606A32E
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 16:24:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9AAE606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=4IGOH4gu
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6c36a47e20fso516679a12.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 08:24:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797265461; x=1797870261; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cxbZ1FoBIziW/pB75VJxWViVoPq5ysUzP2Qd+GzgB3A=;
        b=4IGOH4guNBUif4EepPEzH4Wp9EFlSXN8FmhHOJ+WDgm3vt+S4Qm/UYpIXU+RsPylTn
         u+XHUvGvNBU+lCAFBCPlQ0/DKCGPSy0QZMrYG6+EB/FVdGCOhKa6qMX2OzkYuTjTf5/D
         0JLQjDxVcAIlF9PNTh8OKwBcqNeLHTAMsv0uZmUzjlrocPN1W/xvoYYxXBAP92Cj7NpO
         xnxa2Uf1cxXdPBp0FtvjBGPFXTwq+WMNgS0rI84J9cmlMQhdrhutmm1JeQ+dilQnZxmc
         EaRc4E0Zn9VeNQjDG2iCRrgrmuyPruosz16nq5M3v/iNc47cLBPuM5atM6+2cLMFpCkN
         J9rQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797265461; x=1797870261;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cxbZ1FoBIziW/pB75VJxWViVoPq5ysUzP2Qd+GzgB3A=;
        b=o/dart8wEnR65XqytARNXo558VifF5DzTLEsHwpQtLMmQdbjQPC60dMYe41CRsyWtP
         nCWOTPz1T216bSNBiDj/HKg/IIneI3lFyhSJFfUq3YxHbNtp6RstAjudD4moR1f5F2k5
         VEsenNyrYkncXfC84UyG/j8D34UuGYm/CEfpEv0DvOwUNCcNY/wHCrNoUIa13/CX/MmM
         CqKHyYSlLBH23VyiSVyLIhsayNIDfhc0J/9n3WVJ1mmK898h+Aj6qqi8FWh25pvGS2H0
         E5d0LmKxAiwD8t4yhMBPr4XlvD+/v7YJ89bh5oXIxsn5k3/gdICXWMBXt/S3nN8cYFmJ
         /EpQ==
X-Gm-Message-State: AB4q+uH5GeIkkVbXCptZ+bLmWxO89CZRnMAcIajw7bpRpr4Kcp+BwWRl
	ew8tem10UnCb1SCYiSiFZjIR3NT5CCQk8klwKMJTphLHKvUgZSGsSYg5NkgwCDM4RtE=
X-Gm-Gg: AZFdTZdufiCoJ0Sh/ZQGNQDxaD+GZQw1Cey39IK7aNGgo7n63t+EZmnj5EN8Wfo2QW8
	c0MSqm5EftD0223bLvLTv8NgQb1Av6DXBeMaqt5mQ4NDEckOHuOmx2KquX/UOBTkJ0cmrs2cI3k
	45B2zouP9bACnQJxHb+pqa5BvvszggknYpMIogyl7Cjc85ZAd7VIpEU4qchIiGP3YmpXPzYSMIm
	Gc9zWQOieePTSEdrG476Lxi71P4dumbqs956zSNGmYHOKMQ5ipZPKfR+/k72ncoCbtQXx3HRDAU
	N8QOVHT2YIkWevOK3fyXZ1Ancwhvl2Q7MgW/C4XlkFbMA0eLjCWJ6CuqOHWk6OqqDuMXLoPzyU5
	/GZ+zYDNgqvROLKOZU3l77ilVfWDfm0N54gKbQnTZ6jTVvTiibWGFwkn846rpbl4ZbPAwgLtI8s
	qvmMxu00T/8ggxkAZ4c094n6Xshyq2g48GY6esOkPZIQF19I91NwWA5mq0cjOaXEFbjweyL1seA
	j4ks5rVAH1kDCEH9K4OosntLLOiBOQOVPCvMmiaVmmRQB/5Dd1JNbB+e3vIvlGL/G1eJyi676Zg
	Gan6+BcXCsU5loCDMDDHN2KDMWc8fWP/eEG0H5d7/0+tEtd8gMnIoK5uyVNYqASoasYeVSG6KKo
	kvq4CrsciCyfK701A9Hc=
X-Received: by 2002:a05:6402:3716:b0:6c7:30df:f58 with SMTP id 4fb4d7f45d1cf-6c7624021cfmr496592a12.7.1797265460310;
        Mon, 14 Dec 2026 08:24:20 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40d5331dcsm2349255a12.18.2026.12.14.08.24.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 08:24:19 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 14 Dec 2026 17:24:18 +0100
Message-Id: <DNKLFLCVV31F.12Q4E2JOYZZ07@fairphone.com>
Cc: <linux-arm-msm@vger.kernel.org>, <iommu@lists.linux.dev>,
 <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>
Subject: Re: [PATCH 00/12] iommu: qcom_iommu: implement support for
 instances on MSM8974
From: "Luca Weiss" <luca.weiss@fairphone.com>
To: "Luca Weiss" <luca.weiss@fairphone.com>,
 =?utf-8?q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>, "Dmitry
 Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>, "Joerg Roedel (AMD)"
 <joro@8bytes.org>, "Will Deacon" <will@kernel.org>, "Robin Murphy"
 <robin.murphy@arm.com>, "Rob Herring" <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>,
 "Konrad Dybcio" <konradybcio@kernel.org>, "Rob Clark"
 <robin.clark@oss.qualcomm.com>, "Bjorn Andersson" <andersson@kernel.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20260809-msm8974-iommu-upstream-v1-0-87f5cd492560@oss.qualcomm.com> <1a469aa9-e4c2-4d13-b544-104f4065a14a@gmail.com> <DNKL9N72PJ8H.1NHBYD5SQGLCA@fairphone.com>
In-Reply-To: <DNKL9N72PJ8H.1NHBYD5SQGLCA@fairphone.com>

On Mon Dec 14, 2026 at 5:16 PM CET, Luca Weiss wrote:
> On Thu Oct 15, 2026 at 9:59 PM CEST, Micha=C5=82 Szczepaniak wrote:
>> On 09/08/2026 22:15, Dmitry Baryshkov wrote:
>>
>>> Qualcomm MSM8974 platform has five SMMU instances, used by display, GPU=
,
>>> Venus, VFE (camera) and JPEG encoder. Each of them follows ARM SMMU v1
>>
>> Hi Dmitry,
>>
>> sorry to barge in but I just wanted to let you know that I=C2=A0
>> gave this series a try on the Motorola Moto X 2014 (victara,
>> MSM8974PRO-AC, PM8941 + PM8841) on top of v7.3-rc7 with the
>> msm8974-mainline patches and "clk: qcom: mmcc-msm8974: add
>> GENPD_FLAG_NO_STAY_ON".
>>
>> Display (command mode panel) works through the MDP IOMMU. The GPU
>> works too: the Sailfish OS compositor renders on freedreno (Mesa
>> 25.1.8) through the GPU IOMMU, and I don't see the reboot reported
>> on FP2. I tried 3D acceleration, and it works without issues.
>
> Could you please share your kernel branch, .config and kernel cmdline?
>
> Even trying on exactly v7.3-rc7 with the changes I hit the same issue
>
> [   63.961164] msm_mdp fd900100.display-controller: [drm:adreno_request_f=
w [msm]] loaded qcom/a330_pm4.fw from new location
> [   63.963249] msm_mdp fd900100.display-controller: [drm:adreno_request_f=
w [msm]] loaded qcom/a330_pfp.fw from new location
> [   64.963997] [drm:adreno_idle [msm]] *ERROR* 03030002: timeout waiting =
to drain ringbuffer 0 rptr/wptr =3D 20/12
> (and then many many kernel errors on screen, but USB is already dead
> apparently)
>
> I'm essentially on a branch with these commits:
>
>
> * ARM: dts: qcom: msm8974: add MDSS reset
> * clk: qcom: mmcc-msm8974: add GENPD_FLAG_NO_STAY_ON
>
> * dt-bindings: iommu: qcom,iommu: document the MSM8974 IOMMUs
> * iommu: arm-smmu: add global register definitions used by the QSMMU
> * iommu: qcom_iommu: extract context bank programming into a helper
> * iommu: qcom_iommu: support the short-descriptor pagetable format
> * iommu: qcom_iommu: handle the SMMU global register space
> * iommu: qcom_iommu: support non-TZ-managed instances
> * iommu: qcom_iommu: restore context bank state after power collapse
> * iommu: qcom_iommu: halt the micro-MMU while programming context banks
> * iommu: qcom_iommu: allow faulting transactions to terminate
> * iommu: qcom_iommu: program BFP (prefetch) settings
> * iommu: qcom_iommu: add the MSM8974 instances
> * ARM: dts: qcom: msm8974: add the IOMMUs
>
> Kernel cmdline being "cma=3D256m console=3Dtty0"
>
> @Dmitry: I still need to try your suggestion... didn't have much time
> for this platform lately :(

Quick self-update: tried with this diff that I made a while ago and it
works much much better! When starting up kmscube there's still a hang
but after it works.

[   73.036926] msm_mdp fd900100.display-controller: [drm:adreno_request_fw =
[msm]] loaded qcom/a330_pm4.fw from new location
[   73.039219] msm_mdp fd900100.display-controller: [drm:adreno_request_fw =
[msm]] loaded qcom/a330_pfp.fw from new location
[   76.074606] msm_mdp fd900100.display-controller: [drm:hangcheck_handler =
[msm]] *ERROR* 03030002: hangcheck detected gpu lockup rb 0!
[   76.075349] msm_mdp fd900100.display-controller: [drm:hangcheck_handler =
[msm]] *ERROR* 03030002:     completed fence: 4294967041
[   76.075909] msm_mdp fd900100.display-controller: [drm:hangcheck_handler =
[msm]] *ERROR* 03030002:     submitted fence: 4294967042
[   76.076523] msm_mdp fd900100.display-controller: [drm:recover_worker [ms=
m]] *ERROR* 03030002: hangcheck recover!
[   76.077620] msm_mdp fd900100.display-controller: [drm:recover_worker [ms=
m]] *ERROR* 03030002: offending task: kmscube (kmscube)
[   76.080391] revision: 330 (03030002)
[   76.080516] rb 0: fence:    -254/-254
[   76.080630] rptr:     32
[   76.080722] rb wptr:  32
[   76.080811] CP_SCRATCH_REG0: 0
[   76.080908] CP_SCRATCH_REG1: 0
[   76.081005] CP_SCRATCH_REG2: 4294967041
[   76.081108] CP_SCRATCH_REG3: 0
[   76.081198] CP_SCRATCH_REG4: 0
[   76.081291] CP_SCRATCH_REG5: 0
[   76.081381] CP_SCRATCH_REG6: 0
[   76.081469] CP_SCRATCH_REG7: 0
[   77.074557] [drm:adreno_idle [msm]] *ERROR* 03030002: timeout waiting to=
 drain ringbuffer 0 rptr/wptr =3D 0/20


Rendered 0 frames in 2.910409 sec (0.000000 fps)
Rendered 113 frames in 2.000039 sec (56.498899 fps)
Rendered 227 frames in 4.000177 sec (56.747482 fps)
Rendered 341 frames in 6.000311 sec (56.830383 fps)
Rendered 455 frames in 8.000458 sec (56.871746 fps)
Rendered 569 frames in 10.000594 sec (56.896619 fps)

This behavior actually reminds me a lot of the IOMMU branch I had
somewhat working some years ago, every time kmscube starts, there's a
hang but after it works solid.

Regards
Luca

Diff I currently have - will try tomorrow or so to figure out which part
is the good part.

diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974pro-fairphone-fp2.dts b/arc=
h/arm/boot/dts/qcom/qcom-msm8974pro-fairphone-fp2.dts
index 34c60437551a..130c35990972 100644
--- a/arch/arm/boot/dts/qcom/qcom-msm8974pro-fairphone-fp2.dts
+++ b/arch/arm/boot/dts/qcom/qcom-msm8974pro-fairphone-fp2.dts
@@ -84,6 +84,11 @@ vreg_vph_pwr: vreg-vph-pwr {
=20
 		regulator-always-on;
 	};
+
+	foo {
+		compatible =3D "foobar";
+		power-domains =3D <&rpmpd MSM8974_VDDGFX>;
+	};
 };
=20
 &blsp1_i2c2 {
diff --git a/drivers/clk/qcom/mmcc-msm8974.c b/drivers/clk/qcom/mmcc-msm897=
4.c
index b04885864baf..1a902230d138 100644
--- a/drivers/clk/qcom/mmcc-msm8974.c
+++ b/drivers/clk/qcom/mmcc-msm8974.c
@@ -2400,6 +2400,7 @@ static struct gdsc oxili_gdsc =3D {
 		.name =3D "oxili",
 	},
 	.pwrsts =3D PWRSTS_OFF_ON,
+	.flags =3D ALWAYS_ON,
 };
=20
 static struct gdsc oxilicx_gdsc =3D {
@@ -2409,6 +2410,7 @@ static struct gdsc oxilicx_gdsc =3D {
 	},
 	.parent =3D &oxili_gdsc.pd,
 	.pwrsts =3D PWRSTS_OFF_ON,
+	.flags =3D ALWAYS_ON,
 };
=20
 static struct gdsc oxili_cx_gdsc_msm8226 =3D {


>
> Regards
> Luca
>
>>
>> Hope that helps!
>>
>> Thanks,
>> Micha=C5=82


