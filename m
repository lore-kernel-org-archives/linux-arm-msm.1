Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797444495;
	b=ftgchBCLqOWlDPHV87hCIOtQD2Q3qoQVu38IkWDmlHL20sI28R5ehIHESPft5PHKniZX
	 G7amrRt2qoQtyJ3WEkpDuNGemNmGHoN3r3XC6442pLuIptqrHr6hSSFLKQVT8a7MtVxju
	 Cy7P8FO0EmOJGc0eM/EmDjytCvCxDQ2KdXIOp4aB7Dabmbx0B59nc20rOCMYGfIYsLTfX
	 I9ygjFx1viy6GNWKmni3M3N8Sbbm+K9/nD4MgcIU3Te9zFtUJ3Th1qXFP1Zgv+btIT86o
	 5xVZKWpEtVOnx3Jz+grtC1w9zmNgitsD35lb5NJ1dfF09pRh4A6HtvgBVpIQSheiEvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444495;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tO4Hl3Qmy1ezCk+DAx8GyKI+E6efFfuQwnN47TgVB4w=;
	b=nNGx1SCirigcnokXVD8SQSlt9xrFaA1DgllW+9sf92logBTF6DgALJ49vf/nL5tUZPKH
	 TFClLT4Sl+SKqaaPRH+8e/YRD/dQNbBBhFBoQnGvE0Wd+Bi9JJlQd/hfznQNRlOTEiZAW
	 qOhuh9w+ZLT9XAZ6XEDVcf0GmST4kERvKuf64Bl/DFxNsdmh/w0qxIiHjtXrxif2ZtMoS
	 s5oNN6lnx0uU7eI5Mj/V8G3TryILHcaKAUln38UbbUOQ1ScE6rzZ86I3zx8E0Qf4S/UJb
	 gy3enpIrfbhN8/xjjltA75aTkFmW+oUoh/T0tGSC1zmDRjiQdPnZ+RyPm4RyEA2uWrA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lhrI+WQh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A7Ay0FX+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 920E2606A689
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 18:08:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 920E2606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lhrI+WQh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A7Ay0FX+
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFp5k73946788
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 18:08:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tO4Hl3Qmy1ezCk+DAx8GyKI+E6efFfuQwnN47TgVB4w=; b=lhrI+WQhMsE7fUxq
	XedTVj/2YN3d+WfO6Nd2RaEXlmrLtogUB2RPuKYozy0ampXt0pih0RGk5XrfZaBO
	wFEkX5Tez7CEEyqIe5JskjqnQvgUmSImoZvbybCIxwGRMxz+vBJy7UyaZksctv27
	3wF75thXgCpD+CTa+o8hCukgoxrOhprTG/5sUyest+f64rjjFuE9SLDO5Vc5whph
	WTAalJ8hQ10auUWmxuOYcfOZy3F0t5TlyLGWTIstTZT6aY90ti7M0rUKzIgvHg4Z
	L5CJp9bErBSuxOF7ie41pjtn4TlS42shKeG9XnC9KutzBVxo2fNMaBY3NE9aCz+k
	QIlW3A==
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9aagrm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 18:08:10 +0000 (GMT)
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-720bbdbba3eso851262eaf.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 10:08:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797444490; cv=none;
        d=google.com; s=arc-20260327;
        b=ljf/xY6j7TtD35mkhwtJuRZgY46FvoByKM3hpnQOY9bXiwjMAaurT4Jbr4uBN3hsMy
         J1sz2FKNxuRT3dAT/1Tf/izRkmOquNlJ/v3wstNwReZc/F/IKVs54yPTtOnYsaBw/lfl
         ukBAPJGMNzUMGHmpC5bCrjswLRuXRJQtBJjBpA2ebkIEEuO2WXctnyvBU1oLme4eo6d6
         LbRP0f0W/gvzO8cxXzTnZujAMNJK9v4aI38zr+Dk7U/G1BSYopiQ6BTIzq4uxNf/T8wT
         zi8eE5rYUBZSUkkOui2INxPvFFcVXLP/3ZdQ4RUt7/QzBNIEqBLW949xRC2k4WrK4W87
         Hsvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tO4Hl3Qmy1ezCk+DAx8GyKI+E6efFfuQwnN47TgVB4w=;
        fh=6nJkFKnf9a9fkR8ip8QICdZzy3nvBINxRrQdl48MO1A=;
        b=PJ8iAh4VHaz2TQUFQ9WhDOkMW4p0ga30YosCa2qLWk8a9vLFBVUl4iSyH1kspPi4wo
         9v6iuwLDNWmHC8U8MZ31tr8dojPuTsqI9BhlTrjZXVbLLDWmXotcQEL2/8WAOpUUNvuT
         9u+EHtnhKErmIpOeH+rxGGdmdeCASe1M6Ko3up2R7ZPFYYXd+rN9rT8bTtgvrcwrkQsq
         xYSTiScznj0UZXziMFpLOMH8KSvnK8rd1E3j5epRb3uvuKuHm5BEtAriacRAb5jcUqAH
         xyqoRwCuOf8BATrUnmWudBFOKvdlVh5kYsyq76Xa0n03z7orKTGcSD6f+M7fkHUhBhhi
         zK1w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797444490; x=1798049290; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tO4Hl3Qmy1ezCk+DAx8GyKI+E6efFfuQwnN47TgVB4w=;
        b=A7Ay0FX+sndIP+3vkaeOpHBiZT25BsudsTXjxYzIluEPUOcRRl3oVOxRUuQCwTzrKG
         C+wOc9RdKuVucX0L5B4j1x/Q7UXvbhk3b4xFlzQ1avRPA4FKC5CTTFGGWzozj05/ThPG
         nhzgwToxvOAnsLwBSRWjmUHpzNrUWOdr1VDuPW0kcaj7BN8DlvOaaJKO1K+LawVc5AeI
         l5qJ616hT73p1hpuzVg80qBAX8+mV4G7xagBkmSnCcRBr5xXJk5zuChsbLklGPefjtl2
         fM9p1FBa/xVDemsmIxm2zoKacic3HJo1/i39BYdHLzqkFU+AISmj9KrqUpNEgGHLqSU7
         6dVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797444490; x=1798049290;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tO4Hl3Qmy1ezCk+DAx8GyKI+E6efFfuQwnN47TgVB4w=;
        b=UEqedpPQGVTGQZNUqFhSvhB2ejhgK9srVRrNNL8gIb7N533eVsaHLgO1zted8U23im
         DWRmuZC33mS7qPi4XNd+AGX6YFrMXJjMJmH2eyJSTYSmd+IEGuNuk4BC6utaRmi5ZUSW
         skilS552k8OfYK3JdBRAE0XIMza/BPRVYLhmCqrifP5Hc5EQ5T2hzCbH3HGIWtgCa+df
         Wds0p8jA6IrSFW6WVXUHn12alsk0Qaoz+MO6RITeXq87OKL18+6qfmp48CtgHCi8cJ85
         F7RIGMyyaGDAiG4b/SjvpJeL1OA7DLRsJ1wH9ptZgW0QooAM3txjpV9wwNWPtFKRRMQW
         ggjQ==
X-Forwarded-Encrypted: i=1; AL+hErGdP8idTkwtMzhes2sNCqYSh6K4P0mzABaN075d4OcDOlyASvyc/X0veqLoHIymgsBmOZnpelmM7HhP5qT6@vger.kernel.org
X-Gm-Message-State: AB4q+uHwcIrSJtEUISKKgRCcrtr4wZ88mRSG5mpOQqghDCChc75s2EgX
	0lHgp/VL8+vaBYMVpTrVc0XIVXOaXRv64aO8HZ3/IGgCsmnrmCp5cKzCDmSbHZFNkVCHvgXK945
	mfEsnm+mWc7PtiQ+8zvFMrvQhuPfuxr+evU0sN8PnTRMOV3harYxw6ZVChFjcAgHR+Nka+57eJ6
	Ue0hZfaEflnksjDySWcD9jlR43uSBPfVlk3RDhIF0yuHg=
X-Gm-Gg: AZFdTZdLfxcbC2BUnexvkBG9e/fNp7CqceBRmin9XjkWtTWZB6n+VaVTeenTrEysweb
	NAfF6iMOi6hBI/ZTT/RKV7yy2Ncx4pvqor2B2+ZPV2yKlIre5wmnU1DQKhg2xGmFjOf1P9cBUsc
	pbcxFmJ81ZHgheVe5uekHMVrCwWePX3y7ODhJtOVDMGusf3TIM8WnB/jb53U5uB+ZGQEqO
X-Received: by 2002:a05:6820:814:b0:71d:804:2aa9 with SMTP id 006d021491bc7-71f6df213c3mr3159981eaf.65.1797444489931;
        Wed, 16 Dec 2026 10:08:09 -0800 (PST)
X-Received: by 2002:a05:6820:814:b0:71d:804:2aa9 with SMTP id
 006d021491bc7-71f6df213c3mr3159943eaf.65.1797444489351; Wed, 16 Dec 2026
 10:08:09 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-nord-pcie-fw-dt-v4-0-f32bd46fb9dd@oss.qualcomm.com>
 <20261211-nord-pcie-fw-dt-v4-1-f32bd46fb9dd@oss.qualcomm.com> <20261214-daffy-bouncy-carp-36aad6@quoll>
In-Reply-To: <20261214-daffy-bouncy-carp-36aad6@quoll>
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 23:37:58 +0530
X-Gm-Features: Aa3M54ru8MTl3hZfFpwsn3ZwNRnDWM0akdlX9MxGWM_kqhX8NC7c_BT1VIqTy1g
Message-ID: <CAMyL0qOb3NuWdkUHsJ8b62BpusGAGPiEdT=Uab-Mg6y9ECFJzQ@mail.gmail.com>
Subject: Re: [PATCH v4 1/2] dt-bindings: PCI: qcom,pcie-sa8255p: Add
 compatible for SA8797P PCIe
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, linux-pci@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Rama Krishna <rama.krishna@oss.qualcomm.com>,
        Nitesh Gupta <nitesh.gupta@oss.qualcomm.com>,
        Ayiluri Naga Rashmi <ayiluri.rashmi@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Shazad Hussain <shazad.hussain@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b22d38a cx=c_pps
 a=wURt19dY5n+H4uQbQt9s7g==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=7hYbX8fvEY51C-m_iAUA:9 a=QEXdDO2ut3YA:10 a=-UhsvdU3ccFDOXFxFb4l:22
X-Proofpoint-ORIG-GUID: lh3wFgdbibiytTZoseo3wUKkofAcZJ1z
X-Proofpoint-GUID: lh3wFgdbibiytTZoseo3wUKkofAcZJ1z
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA3MiBTYWx0ZWRfX8OGDOHk+wEl1
 6tbl29Lsm37Wq8g6wu/2hbgwJqlRzQQAKyH/iA6PRGxy5AAr8xuelfKS6V/C9/dztaKrkLtA7K9
 5wZG99HMtj6yuRq4V4oJc4sMjZPv4QQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA3MiBTYWx0ZWRfXwR+a5tJivJYC
 HqVKY2NQnjBhlcTOk46SBoe2sZwBSzbv174GBMSIPoUfFFQHiW3fS64zg8Mg1J2g4GVTKUkQP5I
 D8XVOvnV9Xk0Ir0VjUIHbbuFwDLOfu0BhpwFD1BQdZ05l+yadZNlW4jtujzfjmKT/zZvApLhE4c
 pGq9haoJzf14CjC1Hga1jxccEm7j0h7+LTltgUquMHTSC1ykBCiUaIyL1EPCOG2aBBaOZVY74f4
 CI7kn5ACSbHi5VW7oyg0Fxlpi2VTgMsT7JrQVgwRmhm54TxaLD08NS+2b3WtxiL0RLlUWMj46ab
 slxfDvkY/l7wLBe2HKnWYLI7CXUjUyEMW9aRIRfEl/8nR99kCJGrerh27jcUn4Ldx7kciGjtEm/
 aS5QM7iZs81Zk/mgCDJPUJDeLlb6K6nn4I5CMJXR0iObgeHk0WCi1LmekL/VX71wHsrrfXCXMkc
 QjPza26XTaknmSmTqaw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160072

On Mon, Dec 14, 2026 at 4:04=E2=80=AFPM Krzysztof Kozlowski <krzk@kernel.or=
g> wrote:
>
> On Fri, Dec 11, 2026 at 04:13:14PM +0530, Mrinmay Sarkar wrote:
> > SA8797P is the automotive variant of the Nord SoC. Its PCIe root
> > complex is compatible with the SA8255P PCIe controller, so add
> > "qcom,pcie-sa8797p" with "qcom,pcie-sa8255p" as a fallback compatible
> > and reuse the existing binding.
> >
> > Allow up to three "ranges" entries to accommodate configurations that
> > expose an I/O window in addition to the non-prefetchable and
> > prefetchable memory windows.
> >
> > Allow an optional ninth "global" interrupt in addition to the existing
> > MSI interrupts.
> >
> > Signed-off-by: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
> > ---
> >  .../devicetree/bindings/pci/qcom,pcie-sa8255p.yaml        | 15 +++++++=
++++----
> >  1 file changed, 11 insertions(+), 4 deletions(-)
> >
> > diff --git a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.ya=
ml b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
> > index 1f2d098b8638..36209aaedd31 100644
> > --- a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
> > +++ b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
> > @@ -16,7 +16,12 @@ description:
> >
> >  properties:
> >    compatible:
> > -    const: qcom,pcie-sa8255p
> > +    oneOf:
> > +      - const: qcom,pcie-sa8255p
> > +      - items:
> > +          - enum:
> > +              - qcom,pcie-sa8797p
> > +          - const: qcom,pcie-sa8255p
> >
> >    reg:
> >      description:
> > @@ -30,15 +35,16 @@ properties:
> >      description:
> >        As described in IEEE Std 1275-1994, but must provide at least a
> >        definition of non-prefetchable memory. One or both of prefetchab=
le Memory
> > -      may also be provided.
> > +      and IO Space may also be provided.
> >      minItems: 1
> > -    maxItems: 2
> > +    maxItems: 3
> >
> >    interrupts:
> >      minItems: 8
> > -    maxItems: 8
> > +    maxItems: 9
>
> I don't get why existing device gets its interrupt, but it needs then
> its own commit with own explanation WHY.
>
> Best regards,
> Krzysztof

The additional global interrupt is used for PCIe safety error reporting,
which is supported on both SA8255P and SA8797P. I'll move this
change to a separate commit.

Thanks,
Mrinmay
>
