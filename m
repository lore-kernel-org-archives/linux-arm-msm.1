Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797240912;
	b=ey5FzB3BhYbb5teMwmfFKEZ3Hn+CsRvWabnTQjz18rFxpxpmSL/EozdYPxekb0PrQPCf
	 9jrPGwdFsUyg01NEtUhjoBkF9+H1RLD+JrpwF+aroSWlmxCAFLTVcgKx9WZKxODa3iL4Y
	 CeONYaARVFwyOlHZPNeFrkKjDP6nNzJGHL+YxKdjuxkrEaUotcE7xXmjdZa/3l6Zc2uYJ
	 buljMVg2c2DijGD2feXK6xmTFijbZoaxgMrYYI92ckMZSkupJSG4v0/9yJ9KrD0ILzl3a
	 jV1IqIUpS6M2GL8KOWThmntPbxvW0OCDo+petBeZ7EHYVfpJLMzRt3X46zTAQi5dr3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240912;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BJ5LIW7WhbfwEY0hH5+mtjLminFcMXxH9sXVJ829ODA=;
	b=lhg5Zt5HBBZGWOpaHsoxZWlFUlf4IGLsQnf/0PpBnkbdsJCcKNwcxyO4G8J4x4dxslHa
	 8iBG33g4J2apVTj+4ck38tsrZ+DLeH/csJojG5EltjAGK+907OtKmO9QnEv3YenxrUjGv
	 HQytA8spw3cpdjWELQeUmScMYnmoxdWzorxuM0/VXNW1uB/OZyd7K6JpS/pz+3nEXFgnp
	 K8DDIpIGcOSsJtpNurhVTrJlxwUukc9zrytp590sIXFnIN1AmqoC25kOeJ8thCNVD3fnT
	 aBo7oZCSrTr5VNiFyWQY1LEeu5bJrp9ExunCumxvFvvOdrOHAx+U3fKLiVYaJ0q4RNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="T/bfHGnf";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KGZedNKw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22458606A32C
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 09:35:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22458606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T/bfHGnf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KGZedNKw
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7VA2V3408993
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 09:35:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BJ5LIW7WhbfwEY0hH5+mtjLminFcMXxH9sXVJ829ODA=; b=T/bfHGnfaAua8WY3
	wsVRdNXqWCclegnsKlwFRZbSQ6pfWPcWbvgLYAVJSwRolDn5tTWKdJqYWvztGYz2
	RNdConY+C+XN2kT8pv9yCe9h0XpCQKOxPreHw5aSTJTfWFGLAVQtJ/n/k05UkhfQ
	18yHeQCcywk+Yg1ya9bPqhdfi8l01yPgLi1sXagBP+yukyYxU1NRAX8Y5wrbEVAO
	v1zzaWOfyn62kPBlsyrP1mTYyq746RjwKP4prCHb/uoUaetPpikLH5Kye/6GmfbZ
	Z8XxO5O6IN+Mw97/OCu/d3+UgU23VdLlvDtVwVFey+pe2dEwrzkbkARXlf5I39rc
	ZdZA0g==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfqwagf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 09:35:10 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-949b0d322fbso532203085a.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 01:35:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797240909; cv=none;
        d=google.com; s=arc-20260327;
        b=oYQp88h19on4z35QsvGaDR90d0+Ra+tBHE266hbxq1Cv0YLWJ/0b5yW0uEk7U4e2r3
         A02KaM4WZYJPSCp/Agt4W9udbrvpySbb2bU6zIrnuvWuaBzX7CB+l/BxcNUGCaz0vctz
         Sd6wnTBEhzAvK3qzaGdyrxJagwEk87vllx6KzyIHRbPybTeO+/lx20/HC3RKzwCAtz2T
         JfbS/t5aS4yVhbK6Lt8SCFnXtcC33TCwhtHnZGlbBp67kWvowBi7Pa2qGDKox8OMCUxA
         hb3rOUe/m1FBatuZK1rc2l7J2nBejdptH+5vuJaYAHXCOfhUMBTP468MPgK2RnsDvQcw
         Vktg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BJ5LIW7WhbfwEY0hH5+mtjLminFcMXxH9sXVJ829ODA=;
        fh=2sHEzgliqTbJuetc3zNGgoUku94ZQj9H2H2ZWj/z/do=;
        b=eX/qlcD1Fwv/TqtKQCbFUCsyOU3+YiVV3cjYsQndoSJP8PdnsdpVAsRrkUFGWQAEoG
         a/UFKiMmxRDp5ppchp5g+DRrnc4GecCpi/tS1GhE7inw40U2+acGmN8aZD18lTs5L147
         VuO51z00Fds9OTZEDcYCjpUxuo+ueaAOdYDIz/XZfpQOKg/3g9EL2eOFb/RaIUQCiVe2
         8FGn/tSShzzl9t5PNpXpUkb2g0Ss5pODZMtCaN6jcIaKVWxzp+4eAyWuaCcoVSX9cmL2
         YS9pbszxAuhcncaHUsxpHGQw3oAedEDw0vKjNoJn3ogLhRFYp8NK+Wdgez6TERnv1slo
         +uSw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797240909; x=1797845709; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BJ5LIW7WhbfwEY0hH5+mtjLminFcMXxH9sXVJ829ODA=;
        b=KGZedNKwuhYgxx6YMt7HEKec38QRlopZwBdErADdBL5fXKVqnGZJFSkbfql8VZWdFp
         dhsxAPS79kzWT9sbYYbNTz/ssLu9GAyU2mg4C4c9IxTVYfnnlOvOSbK3VSUIfQuDzQnl
         pL3feY0p7Eni+IBKzkRLnehTqpZtU8q+RUIvI3rFEhCvYmW1RnnhgrHFnUdFjyTJI2J2
         1FgspKsW3zRdm9HhtdwR+j37Zx9y5B84OAKVrBgVZogcEGg6CyS3CjPRc9lHUuZ02y9/
         DMjkjUdyDHPGWkfWZLXsIMHx6dD3QanShPCDa68V+heFGhGUgwTXT2UtTWGwntCSbbbH
         Fe6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797240909; x=1797845709;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BJ5LIW7WhbfwEY0hH5+mtjLminFcMXxH9sXVJ829ODA=;
        b=WkcdvQ5j/PC5Lh52PMhIwRjWbC4YaC8by/Rqy4I4gp/qAwBwVNLENW1Yiz/GvzDzAG
         Ij1y/2OplN6Rgel+UQtQzZlm25jZvd6HRFtLEAT7lzTB6SgQyEAwbjMb9Z71DQb5bCCL
         GOducYOYTON8RJl8Y89wBCMKFR0IzYjdlMjqYgE7cQ0y+QUoSGWGodzE55Euq+rJhlR6
         1ZTwOAm5w/M70TpdUVFl4WygwtpDyqKT6VntPF3aoLRbl4KyyTECqgxbAucJapywJTHX
         fUjyOUtJD8zRfHrGSuI5thAincepeKwOAtmYC/bmTBUUAlqL3sV6T9vWu+3MPhz0uQCs
         Wh6Q==
X-Forwarded-Encrypted: i=1; AL+hErFGKwvio4ZTRE3DxWks3O2r9TBYDfkIle8PTdqvYn/4p8EUTwd0WoFu/cGi9FiWwmLZ/AsWqzaEhbXl9WSQ@vger.kernel.org
X-Gm-Message-State: AB4q+uHt7pMiYhftrtYUVWnijZwFaA0ns/Yyeq+w//DFSWkVIRrdTbNp
	Jygmzv4DVunv7EAZ5TGp31B/60vVwLkulue5IEUtUz2skVR7oZdB1/6B9FJxSzSnPshRacSwLGr
	HOOtDf2FWGrSCSuWBpZH6A9pd35c4r6bxOyBRZX+44skeGlghQqZRgi3cvIfXDDd2sNjX8+VqPp
	qLXfpLN5gCCq6Wbc0VwaBTi3XRFBlOl+UAU71CfWJQu1o=
X-Gm-Gg: AZFdTZdPosnJmcRktYOWxKI4io1lJkwkbPSNKfxMeWhOEzcxaIptkvjzilt6sZmnfWj
	QvTreO3/n/TTfqxYe10Y9wQzz1jKHaRvUNSIrnGiTVQHQRD3/pWPIzgn868hp8nhJOMXaSfPino
	itvtS18J9aJVbeJjYZg1BlV9Y1sy9mIugUwo4uFIkXTcfiCPkx685iNSQjjCP0jzD098YFVD9Mr
	togedOMZ+2v3JqndHiRrrwjwcx14qcd/uvyoFzRT6Guk/b2SrP3Ct2uk9YWYW8RRZ7iPeB5jBC8
	yVNCY0KO6rch5AjtZKG85EdGPBue1VVaQuAyUHQ=
X-Received: by 2002:a05:620a:370c:b0:949:78c0:e186 with SMTP id af79cd13be357-94b0030b03emr1212732085a.25.1797240908944;
        Mon, 14 Dec 2026 01:35:08 -0800 (PST)
X-Received: by 2002:a05:620a:370c:b0:949:78c0:e186 with SMTP id
 af79cd13be357-94b0030b03emr1212729185a.25.1797240908437; Mon, 14 Dec 2026
 01:35:08 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213-camss-clk-bulk-pm-v1-1-97b87738f212@gmail.com>
In-Reply-To: <20261213-camss-clk-bulk-pm-v1-1-97b87738f212@gmail.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 10:34:57 +0100
X-Gm-Features: Aa3M54qpYDGP-ts71KH7m9Bxa4CDy-28HQrO-uCM3lCYBANbfQXdwusRFYUYYH0
Message-ID: <CAFEp6-3-Ldb6RGSDhYCNCZNVhZBaj5ze+Zu1Opz93PxpKawVNg@mail.gmail.com>
Subject: Re: [PATCH] media: qcom: camss: Manage shared PM clocks with clk_bulk
To: gollusciolorenzo@gmail.com
Cc: "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: U4Bj8KkXf5b6F8keoFTbm6uYLSxlieVj
X-Proofpoint-ORIG-GUID: U4Bj8KkXf5b6F8keoFTbm6uYLSxlieVj
X-Authority-Analysis: v=2.4 cv=Yuya1IYX c=1 sm=1 tr=0 ts=6b1fb84e cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8
 a=fqbsm8DkluLp54hRO2IA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzNyBTYWx0ZWRfX6PyFqUlmSbY7
 vZ+D/jfAVhScZZuhzZGEkWMSORhgEVyZwkVmAe63fWcWfTyrWU/ALbi5gKoWrEfz/Ui42Stl8lo
 GFmPIWBjDDOFxg8Qs6aDbW03mDoGcag=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzNyBTYWx0ZWRfX6zEUEf8JzoUX
 fAvwkY5l3nIXGwADQ2pqwtCc/epi7I/jzVmG9gL/jwoa2r3WJSvKYxA6+bzGBwx429r7LM0mvTA
 FyK2AiGuyVtW7zqBLcU2pSJthZKgj1cpgz0NRCeJGgr6cqAIgIgawDXp+dhesmezqDlk6wTpJt4
 dfuV6rxnIKNsLrJZxOMVur62wKgKgo0G/cEtve8wBQYEQ3OYEvnvAoyWIZiwPX7zI6J85m5FCQa
 +YcTerpQS0OJa+Bzaab6eXiTNK6ugm1p8jt6Sg4v2TGT6/mJbuXoQWT2WdUJEOrNiYsg/OvQMz/
 UQE/DDfrtacJ+f7wtmwDpadaeijc31rJbVfZAuKD5oJUj7cUj4GRz8miVX2PpFjST6GvUQr+4PX
 mgvGgxs1toYUUMnRnrAFGcLwloSg0xuQ82RTvmY/4BSJMaENPiDGN572cLLz3WWWcuxMPpvPE/A
 3Br7oRN2Bc5orScULtw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 bulkscore=0 malwarescore=0 adultscore=0
 clxscore=1015 lowpriorityscore=0 phishscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140037

Hi Lorenzo,

On Sun, Dec 13, 2026 at 11:59=E2=80=AFPM Lorenzo Golluscio via B4 Relay
<devnull+gollusciolorenzo.gmail.com@kernel.org> wrote:
>
> From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
>
> Commit e4a73365ec8c ("media: qcom: camss: Add PM clock support and
> integrate with runtime PM") registered shared CAMSS clocks via pm_clk.
> Because pm_clk_add() prepares branch clocks at probe time and
> pm_clk_suspend() only calls clk_disable(), the shared camera AHB clocks
> stay prepared while CAMSS is idle or suspended.
>
> On Qualcomm RPMh platforms (such as Kaanapali and SM8750), keeping these
> clocks prepared pins parent RPMh oscillator clocks (bi_tcxo) requested
> across s2idle and blocks XO shutdown and deep sleep states.
>
> Replace pm_clk with clk_bulk_prepare_enable() and
> clk_bulk_disable_unprepare() in camss_runtime_resume() and
> camss_runtime_suspend(), with a devm cleanup action and a
> devm_clk_bulk_get_enable() fallback when CONFIG_PM is disabled. Also roll
> back previously configured interconnect paths and disable the shared
> clocks if icc_set_bw() fails in camss_runtime_resume().

This means pm_clk is useless on qualcomm platform, instead I would
prefer to help me on the following:
https://lore.kernel.org/all/20261110-clk-leak-v2-0-d044cf0c3f1d@oss.qualcom=
m.com/

Can you test and review the change?

Regards,
Loic

>
> Fixes: e4a73365ec8c ("media: qcom: camss: Add PM clock support and integr=
ate with runtime PM")
> Cc: stable@vger.kernel.org
> Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
> ---
> Tooling note: AI assistance was used during audit and patch drafting; all
> changes, build checks, and runtime s2idle verification on OnePlus Pad 3
> (SM8750) were reviewed and verified by me.
> ---
>  drivers/media/platform/qcom/camss/camss.c | 69 ++++++++++++++++++-------=
------
>  drivers/media/platform/qcom/camss/camss.h |  5 +++
>  2 files changed, 45 insertions(+), 29 deletions(-)
>
> diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/pl=
atform/qcom/camss/camss.c
> index 189f4bada..18c8fa66d 100644
> --- a/drivers/media/platform/qcom/camss/camss.c
> +++ b/drivers/media/platform/qcom/camss/camss.c
> @@ -18,7 +18,6 @@
>  #include <linux/of_graph.h>
>  #include <linux/pm_runtime.h>
>  #include <linux/pm_domain.h>
> -#include <linux/pm_clock.h>
>  #include <linux/slab.h>
>  #include <linux/videodev2.h>
>
> @@ -5970,38 +5969,51 @@ static void camss_genpd_cleanup(struct camss *cam=
ss)
>         dev_pm_domain_detach(camss->genpd, true);
>  }
>
> +static void camss_disable_pm_clks(void *data)
> +{
> +       struct camss *camss =3D data;
> +
> +       if (!camss->pm_clks_on)
> +               return;
> +
> +       clk_bulk_disable_unprepare(camss->num_pm_clks, camss->pm_clks);
> +       camss->pm_clks_on =3D false;
> +}
> +
>  /*
> - * camss_init_pm_clks - set up shared CAMSS clocks
> - *
> - * Clocks listed in res->pm_clks are shared across all CAMSS sub-devices
> - * (e.g. top_ahb, axi).
> + * pm_clk_add() prepares branch clocks at probe time, which keeps parent=
 RPMh
> + * oscillator clocks (such as bi_tcxo) requested even while CAMSS is idl=
e.
> + * Manage the shared clocks with clk_bulk so prepare/unprepare tracks ru=
ntime PM.
>   */
>  static int camss_init_pm_clks(struct camss *camss)
>  {
>         struct device *dev =3D camss->dev;
> -       unsigned int i;
> +       const char * const *names =3D camss->res->pm_clks;
> +       unsigned int i, count =3D 0;
>         int ret;
>
> -       if (!camss->res->pm_clks[0])
> +       while (count < CAMSS_RES_MAX && names[count])
> +               count++;
> +       if (!count)
>                 return 0;
>
> -       if (IS_ENABLED(CONFIG_PM_CLK)) {
> -               ret =3D devm_pm_clk_create(dev);
> -               if (ret)
> -                       return ret;
> -       }
> +       camss->pm_clks =3D devm_kzalloc_objs(dev, *camss->pm_clks, count)=
;
> +       if (!camss->pm_clks)
> +               return -ENOMEM;
>
> -       for (i =3D 0; i < CAMSS_RES_MAX && camss->res->pm_clks[i]; i++) {
> -               if (IS_ENABLED(CONFIG_PM_CLK))
> -                       ret =3D pm_clk_add(dev, camss->res->pm_clks[i]);
> -               else
> -                       ret =3D PTR_ERR_OR_ZERO(devm_clk_get_enabled(dev,=
 camss->res->pm_clks[i]));
> -               if (ret)
> -                       return dev_err_probe(dev, ret, "failed to set up =
pm clock %s\n",
> -                                            camss->res->pm_clks[i]);
> -       }
> +       for (i =3D 0; i < count; i++)
> +               camss->pm_clks[i].id =3D names[i];
>
> -       return 0;
> +       if (!IS_ENABLED(CONFIG_PM))
> +               return devm_clk_bulk_get_enable(dev, count, camss->pm_clk=
s);
> +
> +       ret =3D devm_clk_bulk_get(dev, count, camss->pm_clks);
> +       if (ret)
> +               return dev_err_probe(dev, ret, "failed to get shared cloc=
ks\n");
> +
> +       camss->num_pm_clks =3D count;
> +
> +       return devm_add_action_or_reset(dev, camss_disable_pm_clks, camss=
);
>  }
>
>  /*
> @@ -6500,12 +6512,9 @@ static int __maybe_unused camss_runtime_suspend(st=
ruct device *dev)
>         }
>
>         cpu_latency_qos_remove_request(&camss->cpu_latency);
> +       camss_disable_pm_clks(camss);
>
> -#if IS_ENABLED(CONFIG_PM_CLK)
> -       return pm_clk_suspend(dev);
> -#else
>         return 0;
> -#endif
>  }
>
>  static int __maybe_unused camss_runtime_resume(struct device *dev)
> @@ -6515,11 +6524,10 @@ static int __maybe_unused camss_runtime_resume(st=
ruct device *dev)
>         int i;
>         int ret;
>
> -#if IS_ENABLED(CONFIG_PM_CLK)
> -       ret =3D pm_clk_resume(dev);
> +       ret =3D clk_bulk_prepare_enable(camss->num_pm_clks, camss->pm_clk=
s);
>         if (ret)
>                 return ret;
> -#endif
> +       camss->pm_clks_on =3D camss->num_pm_clks !=3D 0;
>
>         cpu_latency_qos_add_request(&camss->cpu_latency,
>                                     CAMSS_CPU_LATENCY_US);
> @@ -6529,7 +6537,10 @@ static int __maybe_unused camss_runtime_resume(str=
uct device *dev)
>                                  icc_res[i].icc_bw_tbl.avg,
>                                  icc_res[i].icc_bw_tbl.peak);
>                 if (ret) {
> +                       while (i > 0)
> +                               icc_set_bw(camss->icc_path[--i], 0, 0);
>                         cpu_latency_qos_remove_request(&camss->cpu_latenc=
y);
> +                       camss_disable_pm_clks(camss);
>                         return ret;
>                 }
>         }
> diff --git a/drivers/media/platform/qcom/camss/camss.h b/drivers/media/pl=
atform/qcom/camss/camss.h
> index 734023839..a3a4ccff2 100644
> --- a/drivers/media/platform/qcom/camss/camss.h
> +++ b/drivers/media/platform/qcom/camss/camss.h
> @@ -26,6 +26,8 @@
>  #include "camss-vfe.h"
>  #include "camss-format.h"
>
> +struct clk_bulk_data;
> +
>  #define to_camss(ptr_module)   \
>         container_of(ptr_module, struct camss, ptr_module)
>
> @@ -126,6 +128,9 @@ struct camss_resources {
>  };
>
>  struct camss {
> +       struct clk_bulk_data *pm_clks;
> +       unsigned int num_pm_clks;
> +       bool pm_clks_on;
>         struct v4l2_device v4l2_dev;
>         struct v4l2_async_notifier notifier;
>         struct media_device media_dev;
>
> ---
> base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
> change-id: 20261213-camss-clk-bulk-pm-0561d2efdf9e
>
> Best regards,
> --
> Lorenzo Golluscio <gollusciolorenzo@gmail.com>
>
>
